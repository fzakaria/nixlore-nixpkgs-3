From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] misskey: 2026.10.1 -> 2026.11.0
Date: Sun, 15 Nov 2026 05:42:03 +0000
Message-ID: <588477.patch.1e1393227ce2@nixpkgs.nixlore.dev>
In-Reply-To: <588477@nixpkgs.nixlore.dev>
References: <588477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588477/commits/1e1393227ce2ca45d4fac96a5383f599b19429cc
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261115054203.ayXyJXxWpkwLzrv8Xbad6S3797T5KoitZmnqaV0y6gs@z>

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/mi/misskey/package.nix | 31 +++++++++--------------------
 1 file changed, 9 insertions(+), 22 deletions(-)

diff --git a/pkgs/by-name/mi/misskey/package.nix b/pkgs/by-name/mi/misskey/package.nix
index c60a618d1f70..c686ae4b253f 100644
--- a/pkgs/by-name/mi/misskey/package.nix
+++ b/pkgs/by-name/mi/misskey/package.nix
@@ -22,34 +22,19 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "misskey";
-  version = "2026.10.1";
+  version = "2026.11.0";
+
+  strictDeps = true;
+  __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "misskey-dev";
     repo = "misskey";
     tag = finalAttrs.version;
-    hash = "sha256-6N2YUs/iw4KCBM8ltjjwxTMJTstNXxNbXWQeZQPUXG0=";
+    hash = "sha256-Pwsj4UeoA8J2TPwqYtGdfbggm0COsiPVNW4tQZF1dZE=";
     fetchSubmodules = true;
   };
 
-  postPatch = ''
-    # Misskey converts its YAML config to JSON at runtime, which doesn't work
-    # because it tries to write it to the Nix store. As a workaround, hardcode
-    # this to a path which the service can write to until a better solution is
-    # supported, upstream.
-    # https://github.com/misskey-dev/misskey/issues/17075
-    substituteInPlace packages/backend/src/config.ts \
-      --replace-fail \
-        "resolve(projectBuiltDir, '.config.json')" \
-        "resolve('/run/misskey/default.json')"
-    substituteInPlace {.,packages/backend}/package.json \
-      --replace-fail "pnpm compile-config && " ""
-
-    # Misskey complains about nodejs version being too old https://github.com/misskey-dev/misskey/blob/14554ff2b49d9b1a26d9a1444e783f08eaa29444/packages/backend/package.json#L7
-    substituteInPlace pnpm-workspace.yaml \
-      --replace-fail 'engineStrict: true' 'engineStrict: false'
-  '';
-
   nativeBuildInputs = [
     nodejs
     pnpmConfigHook
@@ -65,13 +50,15 @@ stdenv.mkDerivation (finalAttrs: {
       pname
       version
       src
-      postPatch
       ;
     inherit pnpm;
     fetcherVersion = 5;
-    hash = "sha256-mZ4fnibh35jpUfR9w+yP6Zg7LQTmDxDqCNQzOXz7Ph0=";
+    hash = "sha256-zm25NWE+NaklRK/vc8Ti28QdDINqFp17MkT1uWuDF0M=";
   };
 
+  # config.verify-deps-before-run during build time
+  env.PNPM_CONFIG_VERIFY_DEPS_BEFORE_RUN = false;
+
   preBuild = ''
     # In darwin sandboxed build, scripts will try to call preinstalled sed outside of the sandbox
     patchShebangs packages/*/node_modules/.bin
