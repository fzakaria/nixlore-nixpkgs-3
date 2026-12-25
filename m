From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] obscura: 0.2.5 -> 0.2.9
Date: Fri, 25 Dec 2026 22:14:28 +0000
Message-ID: <607416.patch.cdc54a5a1fb3@nixpkgs.nixlore.dev>
In-Reply-To: <607416@nixpkgs.nixlore.dev>
References: <607416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607416/commits/cdc54a5a1fb3f39fe6f1b8119cfddff07c964646
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ob/obscura/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ob/obscura/package.nix b/pkgs/by-name/ob/obscura/package.nix
index a09b05b2f33a..659425b2d63a 100644
--- a/pkgs/by-name/ob/obscura/package.nix
+++ b/pkgs/by-name/ob/obscura/package.nix
@@ -20,16 +20,16 @@ in
 rustPlatform.buildRustPackage rec {
   pname = "obscura";
   __structuredAttrs = true;
-  version = "0.2.5";
+  version = "0.2.9";
 
   src = fetchFromGitHub {
     owner = "h4ckf0r0day";
     repo = "obscura";
     rev = "v${version}";
-    hash = "sha256-92Y4sjlH9K8PBjpLaCq84y9tu8fcEDzIDFRBDjEU2a0=";
+    hash = "sha256-hAVAuL9fY9FdDL7dCRzqL8cdeRnDT/hO1VOipVYn/Bw=";
   };
 
-  cargoHash = "sha256-kQ4RmRigvaHZ5D+QRlj/lNi9V2NXwjF6zezwlHSdB14=";
+  cargoHash = "sha256-F1ZKq81DfdN5+jNwJSGWPSPf9n6Vvf8sVyCcq6zyAYo=";
 
   # Enable the `render` (HTML rendering/PDF) and `stealth` (anti-bot
   # evasion) features.
@@ -72,7 +72,7 @@ rustPlatform.buildRustPackage rec {
     OPENSSL_NO_VENDOR = 1;
     RUSTY_V8_ARCHIVE = librusty_v8;
     # Upstream never bumps the workspace Cargo.toml version per release (still
-    # 0.1.0 at the v0.2.5 tag); obscura-cli/build.rs only reports the git tag
+    # 0.1.0 at the v0.2.9 tag); obscura-cli/build.rs only reports the git tag
     # on GitHub Actions and otherwise falls back to CARGO_PKG_VERSION. Pin it
     # here so `obscura --version` matches the packaged release.
     OBSCURA_VERSION = version;
