From: "Benjamin Sparks" <b.sparks@alugha.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] uv: 0.13.13 -> 0.14.0
Date: Fri, 18 Dec 2026 00:11:53 +0000
Message-ID: <604011.patch.3d49c4b858a9@nixpkgs.nixlore.dev>
In-Reply-To: <604011@nixpkgs.nixlore.dev>
References: <604011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604011/commits/3d49c4b858a9f4a06c6324ac720a3e2a6e163123
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/astral-sh/uv/compare/0.13.13...0.14.0

Changelog: https://github.com/astral-sh/uv/blob/0.14.0/CHANGELOG.md
---
 pkgs/by-name/uv/uv/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/uv/uv/package.nix b/pkgs/by-name/uv/uv/package.nix
index 5c4b4355ea38..2cb17d66b78a 100644
--- a/pkgs/by-name/uv/uv/package.nix
+++ b/pkgs/by-name/uv/uv/package.nix
@@ -22,17 +22,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "uv";
-  version = "0.13.13";
+  version = "0.14.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "astral-sh";
     repo = "uv";
     tag = finalAttrs.version;
-    hash = "sha256-wxyuVg9BnR1qBpZgWU+MPhLgElFRDcVXz+etXde6mP8=";
+    hash = "sha256-P+BcCF7pDaXNIawZPcE2986TWFlI323bC2CHRq8uiaY=";
   };
 
-  cargoHash = "sha256-L69h9+Sb0mDMWPnTwE5C2+cT6hznmZr/z82g2Hu3RX0=";
+  cargoHash = "sha256-Ry4hIAvsCINTrHu0llbGjCGAH3cjcjdgZdsACH9bszw=";
 
   buildInputs = [
     aws-lc
@@ -68,7 +68,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     )
     # uvx runs the uv next to it, so the wrapper also covers uvx.
     + ''
-      wrapProgram $out/bin/uv --set-default UV_SYSTEM_CERTS 1
+      wrapProgram $out/bin/uv --set-default UV_TLS_CA_STORE system,bundled
     '';
 
   nativeInstallCheckInputs = [ versionCheckHook ];
