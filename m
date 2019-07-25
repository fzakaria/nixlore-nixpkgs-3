From: "Atkins" <atkins@fstk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Avoid rustPlatform altering `.cargo/config` in source dir
Date: Thu, 25 Jul 2019 17:14:05 +0000
Message-ID: <65385.patch.8a5f6788c558@nixpkgs.nixlore.dev>
In-Reply-To: <65385@nixpkgs.nixlore.dev>
References: <65385@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65385/commits/8a5f6788c55853b776258242ac25a24540386457
X-GitHub-Login: AtkinsChang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/default.nix | 15 +++++++--------
 1 file changed, 7 insertions(+), 8 deletions(-)

diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
index 762a61b8a579..94873c32a4e6 100644
--- a/pkgs/build-support/rust/default.nix
+++ b/pkgs/build-support/rust/default.nix
@@ -72,14 +72,6 @@ in stdenv.mkDerivation (args // {
     substitute $config .cargo/config \
       --subst-var-by vendor "$(pwd)/$cargoDepsCopy"
 
-    unset cargoDepsCopy
-
-    export RUST_LOG=${logLevel}
-  '' + (args.postUnpack or "");
-
-  configurePhase = args.configurePhase or ''
-    runHook preConfigure
-    mkdir -p .cargo
     cat >> .cargo/config <<'EOF'
     [target."${stdenv.buildPlatform.config}"]
     "linker" = "${ccForBuild}"
@@ -89,6 +81,13 @@ in stdenv.mkDerivation (args // {
     ''}
     EOF
     cat .cargo/config
+
+    unset cargoDepsCopy
+    export RUST_LOG=${logLevel}
+  '' + (args.postUnpack or "");
+
+  configurePhase = args.configurePhase or ''
+    runHook preConfigure
     runHook postConfigure
   '';
 
