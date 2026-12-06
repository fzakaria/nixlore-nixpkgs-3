From: "Marie Ramlow" <marie@marie.cologne>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] renovate: use versionCheckHook
Date: Sun, 06 Dec 2026 11:24:29 +0000
Message-ID: <598285.patch.4cd84fd7685b@nixpkgs.nixlore.dev>
In-Reply-To: <598285@nixpkgs.nixlore.dev>
References: <598285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598285/commits/4cd84fd7685bdc9160a5ae58a81c2128f3d1b093
X-GitHub-Login: NyCodeGHG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/re/renovate/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/re/renovate/package.nix b/pkgs/by-name/re/renovate/package.nix
index 8b401438790f..52e7d336f446 100644
--- a/pkgs/by-name/re/renovate/package.nix
+++ b/pkgs/by-name/re/renovate/package.nix
@@ -14,6 +14,7 @@
   nix-update-script,
   yq-go,
   cctools,
+  versionCheckHook,
 }:
 
 let
@@ -52,6 +53,9 @@ stdenv.mkDerivation (finalAttrs: {
     cctools # contains libtool, required by better-sqlite3
   ];
 
+  nativeInstallCheckInputs = [ versionCheckHook ];
+  doInstallCheck = true;
+
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     inherit pnpm;
