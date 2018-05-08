From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] 1password: use makeWrapper
Date: Tue, 08 May 2018 01:36:23 +0000
Message-ID: <40158.patch.818bde2ddd0e@nixpkgs.nixlore.dev>
In-Reply-To: <40158@nixpkgs.nixlore.dev>
References: <40158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40158/commits/818bde2ddd0e0c6f9eec2f2e30ae154986a3a8bd
X-GitHub-Login: joelburget
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/1password/default.nix | 11 ++++++-----
 1 file changed, 6 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/misc/1password/default.nix b/pkgs/applications/misc/1password/default.nix
index 06c556dcdc52..9ae7e9190310 100644
--- a/pkgs/applications/misc/1password/default.nix
+++ b/pkgs/applications/misc/1password/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchzip }:
+{ stdenv, lib, fetchzip, makeWrapper }:
 
 let
   src =
@@ -14,14 +14,15 @@ let
 in stdenv.mkDerivation {
   name = "1password-0.4";
   inherit src;
+  nativeBuildInputs = [ makeWrapper ];
   installPhase = ''
     mkdir -p $out/bin
-    cp op $out/bin/op.wrapped
+    install -D op $out/share/1password/op
 
     # https://github.com/NixOS/patchelf/issues/66#issuecomment-267743051
-    echo "#!/bin/sh" > $out/bin/op
-    echo $(< $NIX_CC/nix-support/dynamic-linker) $out/bin/op.wrapped \"\$@\" >> $out/bin/op
-    chmod +x $out/bin/op
+    makeWrapper $(cat $NIX_CC/nix-support/dynamic-linker) $out/bin/op \
+      --argv0 op \
+      --add-flags $out/share/1password/op
   '';
   meta = with lib; {
     description = "1Password command-line tool";
