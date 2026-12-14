From: "Herwig Hochleitner" <herwig@bendlas.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] headplane: move release notes to correct file
Date: Mon, 14 Dec 2026 16:34:49 +0000
Message-ID: <602388.patch.bf1ee7299daf@nixpkgs.nixlore.dev>
In-Reply-To: <602388@nixpkgs.nixlore.dev>
References: <602388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602388/commits/bf1ee7299daf383a4f90cd5481f5296e2d7523be
X-GitHub-Login: bendlas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../doc/manual/release-notes/rl-2611.section.md | 17 -----------------
 .../doc/manual/release-notes/rl-2705.section.md | 17 +++++++++++++++++
 2 files changed, 17 insertions(+), 17 deletions(-)

diff --git a/nixos/doc/manual/release-notes/rl-2611.section.md b/nixos/doc/manual/release-notes/rl-2611.section.md
index c534d661d8ec..d85eb4a4746a 100644
--- a/nixos/doc/manual/release-notes/rl-2611.section.md
+++ b/nixos/doc/manual/release-notes/rl-2611.section.md
@@ -317,23 +317,6 @@
 - [`services.litellm`](#opt-services.litellm.enable) fails to start without a master key since `litellm` 1.104.0, which refuses to serve unauthenticated requests.
   Set `LITELLM_MASTER_KEY` through [](#opt-services.litellm.environmentFile).
 
-- The `services.headplane.settings` option has been restructured so
-  that it accepts freeform types. For that, intermediate `submodule`
-  have been removed, along with any `nullOr` wrappers. All leaf option
-  definitions are unchanged in name, type, default, and description.
-
-  This is a breaking change for configurations that relied on the
-  removed nullability: `settings.server.proxy_auth`,
-  `settings.integration.agent` and `settings.server.oidc` are now
-  always-present groups (instead of `null` when unset) and freeform
-  keys are now accepted beneath them. The generated `config.yaml` is
-  unchanged for configurations that left those groups at their
-  defaults or set `enabled = true`; a disabled
-  `proxy_auth`/`agent`/`oidc` is still omitted from the output.
-
-  Existing configurations that set `settings.oidc` without `enable` must
-  now also set `settings.oidc.enable = true` to enable OIDC.
-
 - Artalk has been updated to 2.10.0. Its default configuration and data
   directory discovery changed; see the [upstream migration
   guide](https://artalk.js.org/en/guide/releases/v2.10.0.html) when invoking
diff --git a/nixos/doc/manual/release-notes/rl-2705.section.md b/nixos/doc/manual/release-notes/rl-2705.section.md
index f32619527df7..1c02a553147a 100644
--- a/nixos/doc/manual/release-notes/rl-2705.section.md
+++ b/nixos/doc/manual/release-notes/rl-2705.section.md
@@ -35,6 +35,23 @@
   - Values other than booleans, ints, strings, paths or packages will be rejected.
   - `null` values now unset the value instead of producing an empty string.
 
+- The `services.headplane.settings` option has been restructured so
+  that it accepts freeform types. For that, intermediate `submodule`
+  have been removed, along with any `nullOr` wrappers. All leaf option
+  definitions are unchanged in name, type, default, and description.
+
+  This is a breaking change for configurations that relied on the
+  removed nullability: `settings.server.proxy_auth`,
+  `settings.integration.agent` and `settings.server.oidc` are now
+  always-present groups (instead of `null` when unset) and freeform
+  keys are now accepted beneath them. The generated `config.yaml` is
+  unchanged for configurations that left those groups at their
+  defaults or set `enabled = true`; a disabled
+  `proxy_auth`/`agent`/`oidc` is still omitted from the output.
+
+  Existing configurations that set `settings.oidc` without `enable` must
+  now also set `settings.oidc.enable = true` to enable OIDC.
+
 - `shellhub-agent` was updated to 0.32.0. The agent now refuses a plain `http://` value for [](#opt-services.shellhub-agent.server) on a host that is not loopback. To keep a plain HTTP server, set `systemd.services.shellhub-agent.environment.SHELLHUB_ALLOW_INSECURE_SERVER = "true"`. SFTP for accounts with a restricted shell (for example `nologin` or `git-shell`) now needs `SHELLHUB_SFTP_ALLOW_RESTRICTED_SHELLS = "true"` in the same place.
 
 ## Other Notable Changes {#sec-release-27.05-notable-changes}
