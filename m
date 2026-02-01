From: "Acid Bong" <acidbong@tilde.club>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] xterm: patch executables in locale-specific wrappers
Date: Sun, 01 Feb 2026 17:39:51 +0000
Message-ID: <485982.patch.6801d1fec021@nixpkgs.nixlore.dev>
In-Reply-To: <485982@nixpkgs.nixlore.dev>
References: <485982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/485982/commits/6801d1fec021a4118e459e9d26182d90bbc79983
X-GitHub-Login: acid-bong
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xt/xterm/package.nix | 22 ++++++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/pkgs/by-name/xt/xterm/package.nix b/pkgs/by-name/xt/xterm/package.nix
index fb1a1e777142..f38afaeffae3 100644
--- a/pkgs/by-name/xt/xterm/package.nix
+++ b/pkgs/by-name/xt/xterm/package.nix
@@ -17,10 +17,15 @@
   fontconfig,
   pkg-config,
   makeWrapper,
+  patsh,
   nixosTests,
   pkgsCross,
   gitUpdater,
   enableDecLocator ? true,
+  glibc,
+  gnused,
+  xmessage,
+  gawk,
 }:
 
 stdenv.mkDerivation (finalAttrs: {
@@ -43,6 +48,7 @@ stdenv.mkDerivation (finalAttrs: {
     makeWrapper
     pkg-config
     fontconfig
+    patsh
   ];
 
   buildInputs = [
@@ -59,6 +65,13 @@ stdenv.mkDerivation (finalAttrs: {
     luit
     # for `patchShebangs`
     bashNonInteractive
+    # for patsh
+    gnused
+    gawk
+    xmessage
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isGnu [
+    glibc
   ];
 
   configureFlags = [
@@ -97,6 +110,15 @@ stdenv.mkDerivation (finalAttrs: {
   enableParallelBuilding = true;
 
   postInstall = ''
+    for wrapper in $out/bin/{u,koi8r}xterm; do
+      patsh -f $wrapper -s ${builtins.storeDir} --path "$HOST_PATH"
+      substituteInPlace $wrapper \
+        --replace-fail "XTERM_PROGRAM=xterm" "XTERM_PROGRAM=$out/bin/xterm" \
+      ${lib.optionalString stdenv.hostPlatform.isGnu ''
+        --replace-fail "locale >/dev/null" "${lib.getExe' glibc "locale"} >/dev/null"
+      ''}
+    done
+
     for bin in $out/bin/*; do
       wrapProgram $bin --set XAPPLRESDIR $out/lib/X11/app-defaults/
     done
