From: "Thane Gill" <me@thanegill.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/changedetection-io: use ghcr.io/browserless/chromium (v2)
Date: Thu, 12 Nov 2026 05:20:37 +0000
Message-ID: <587027.patch.7a9a5754e348@nixpkgs.nixlore.dev>
In-Reply-To: <587027@nixpkgs.nixlore.dev>
References: <587027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587027/commits/7a9a5754e348c41952cc4e2e78d83845ce237573
X-GitHub-Login: thanegill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

playwrightSupport ran docker.io/browserless/chrome, the browserless 1
image, which has not been rebuilt since 2024-02-16, so the Chrome it
runs is about 2.75 years old. Browserless 2 is published as
ghcr.io/browserless/chromium.

Browserless 2 is a drop-in for the playwright fetcher. changedetection
connects with connect_over_cdp(PLAYWRIGHT_DRIVER_URL), and browserless 2
serves its Chromium CDP route at both `/` and `/chromium`, so the URL
keeps its root path. Its legacy shim (src/shim.ts) still maps v1 query
parameters onto the `launch` option: `stealth=1` becomes
`launch={"stealth":true}` and a `--flag=value` parameter becomes a
Chrome argument.

Drop `--disable-web-security` from the URL as a hardening choice: it
switches off the same-origin policy for every page the fetcher opens.
The flag still works in browserless 2 (the shim passes it to Chrome),
but changedetection does not need it, since its scripts run in the page
and it sets bypass_csp itself, and upstream's sample
PLAYWRIGHT_DRIVER_URL does not use it. Add `blockAds=true` to the URL,
because browserless 2 ignores DEFAULT_BLOCK_ADS and takes ad blocking
only per connection.

Update the container environment from the warnings browserless 2 logs at
startup: rename CONNECTION_TIMEOUT to TIMEOUT and
MAX_CONCURRENT_SESSIONS to CONCURRENT with the same values, and drop
PREBOOT_CHROME, CHROME_REFRESH_TIME, DEFAULT_BLOCK_ADS and
DEFAULT_STEALTH, which it ignores (stealth stays on through the URL).
Also drop SCREEN_WIDTH, SCREEN_HEIGHT and SCREEN_DEPTH: browserless 2
never reads them, starts its Xvfb at a fixed 1024x768x16 and gives
headless Chrome --screen-info={1920x1080}, and changedetection sets no
viewport of its own.

Point the playwright node of nixosTests.changedetection-io at a pinned
ghcr.io/browserless/chromium image, since podman cannot pull the new
image inside the test VM, and drop its PREBOOT_CHROME override, which
browserless 2 ignores.

Based on #528320, which first proposed the image change.

Co-authored-by: vacy <vacy@users.noreply.github.com>
Assisted-by: Claude Code (Claude Opus 5.5)
---
 nixos/doc/manual/release-notes/rl-2705.section.md |  8 ++++++++
 .../services/web-apps/changedetection-io.nix      | 15 ++++-----------
 nixos/tests/changedetection-io.nix                | 14 +++++---------
 3 files changed, 17 insertions(+), 20 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index f93d20727a38..5a192263a322 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -38,6 +38,14 @@
   - Values other than booleans, ints, strings, paths or packages will be rejected.
   - `null` values now unset the value instead of producing an empty string.
 
+- [`services.changedetection-io.playwrightSupport`](#opt-services.changedetection-io.playwrightSupport) runs browserless 2 from `ghcr.io/browserless/chromium`.
+  It replaces the browserless 1 image `docker.io/browserless/chrome`, last updated in February 2024.
+  Browserless 2 doesn't pre-boot Chrome, so each fetch launches its own browser.
+  The container's `environment` sets `TIMEOUT` and `CONCURRENT` in place of `CONNECTION_TIMEOUT` and `MAX_CONCURRENT_SESSIONS`.
+  It drops `PREBOOT_CHROME`, `CHROME_REFRESH_TIME`, `DEFAULT_BLOCK_ADS`, `DEFAULT_STEALTH` and the `SCREEN_*` variables, since browserless 2 ignores them.
+  `PLAYWRIGHT_DRIVER_URL` requests stealth and ad blocking, and no longer passes `--disable-web-security`.
+  If you override `virtualisation.oci-containers.containers.changedetection-io-playwright.image` or its `environment`, check your overrides against the [browserless 2 migration guide](https://github.com/browserless/browserless/blob/main/MIGRATION-2.0.md#docker).
+
 - `shellhub-agent` was updated to 0.32.0. The agent now refuses a plain `http://` value for [](#opt-services.shellhub-agent.server) on a host that is not loopback. To keep a plain HTTP server, set `systemd.services.shellhub-agent.environment.SHELLHUB_ALLOW_INSECURE_SERVER = "true"`. SFTP for accounts with a restricted shell (for example `nologin` or `git-shell`) now needs `SHELLHUB_SFTP_ALLOW_RESTRICTED_SHELLS = "true"` in the same place.
 
 - `komodo` is now 2.4.0. Komodo 2.4.0 removes Periphery passkey authentication, and `services.komodo-periphery.passkeyFiles` is removed. Set [](#opt-services.komodo-periphery.auth.corePublicKeys) before upgrading: without it, Periphery trusts the first Core that connects. Back up the Core database and the private key files before upgrading, because Komodo 2.3 cannot read them after the first start of 2.4. See the [upstream release notes](https://github.com/moghtech/komodo/releases/tag/v2.4.0) for all breaking changes.
diff --git a/nixos/modules/services/web-apps/changedetection-io.nix b/nixos/modules/services/web-apps/changedetection-io.nix
index 6b6699935971..c556f71ce84d 100644
--- a/nixos/modules/services/web-apps/changedetection-io.nix
+++ b/nixos/modules/services/web-apps/changedetection-io.nix
@@ -150,7 +150,7 @@ in
             ++ lib.optional (cfg.baseURL != null) "BASE_URL=${cfg.baseURL}"
             ++ lib.optional cfg.behindProxy "USE_X_SETTINGS=1"
             ++ lib.optional cfg.webDriverSupport "WEBDRIVER_URL=http://127.0.0.1:${toString cfg.chromePort}/wd/hub"
-            ++ lib.optional cfg.playwrightSupport "PLAYWRIGHT_DRIVER_URL=ws://127.0.0.1:${toString cfg.chromePort}/?stealth=1&--disable-web-security=true";
+            ++ lib.optional cfg.playwrightSupport "PLAYWRIGHT_DRIVER_URL=ws://127.0.0.1:${toString cfg.chromePort}/?stealth=1&blockAds=true";
             EnvironmentFile = mkIf (cfg.environmentFile != null) cfg.environmentFile;
             ExecStart = ''
               ${cfg.package}/bin/changedetection.py \
@@ -202,18 +202,11 @@ in
 
         (mkIf cfg.playwrightSupport {
           changedetection-io-playwright = {
-            image = "docker.io/browserless/chrome";
+            image = "ghcr.io/browserless/chromium";
             environment = {
-              SCREEN_WIDTH = "1920";
-              SCREEN_HEIGHT = "1024";
-              SCREEN_DEPTH = "16";
               ENABLE_DEBUGGER = "false";
-              PREBOOT_CHROME = "true";
-              CONNECTION_TIMEOUT = "300000";
-              MAX_CONCURRENT_SESSIONS = "10";
-              CHROME_REFRESH_TIME = "600000";
-              DEFAULT_BLOCK_ADS = "true";
-              DEFAULT_STEALTH = "true";
+              TIMEOUT = "300000";
+              CONCURRENT = "10";
             };
             ports = [
               "127.0.0.1:${toString cfg.chromePort}:3000"
diff --git a/nixos/tests/changedetection-io.nix b/nixos/tests/changedetection-io.nix
index c6c4ac6fd980..101aaeecb5e1 100644
--- a/nixos/tests/changedetection-io.nix
+++ b/nixos/tests/changedetection-io.nix
@@ -51,18 +51,14 @@ in
         imports = [ browserConfig ];
         services.changedetection-io.playwrightSupport = true;
 
-        # nix run nixpkgs#nix-prefetch-docker -- --image-name browserless/chrome --final-image-name docker.io/browserless/chrome
-        # Prebooting starts a Chrome per allowed session, which a test VM can't afford.
-        virtualisation.oci-containers.containers.changedetection-io-playwright.environment.PREBOOT_CHROME =
-          lib.mkForce "false";
-
+        # nix run nixpkgs#nix-prefetch-docker -- --image-name ghcr.io/browserless/chromium --os linux --arch amd64
         virtualisation.oci-containers.containers.changedetection-io-playwright.imageFile =
           pkgs.dockerTools.pullImage
             {
-              imageName = "browserless/chrome";
-              imageDigest = "sha256:57d19e414d9fe4ae9d2ab12ba768c97f38d51246c5b31af55a009205c136012f";
-              hash = "sha256-Or2XoaYtVBQKI6lYClk46dL97eKTpm8LAGTQxmmiTPc=";
-              finalImageName = "docker.io/browserless/chrome";
+              imageName = "ghcr.io/browserless/chromium";
+              imageDigest = "sha256:c843c55eea690d81230eb6369b201ac0f9dd76f6e4558509be42fd62953f945d";
+              hash = "sha256-aPWyOa667HGRrecFgE0XmtbAjTrspzM5uXVrmi0Bpjk=";
+              finalImageName = "ghcr.io/browserless/chromium";
               finalImageTag = "latest";
             };
       };
