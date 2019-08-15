From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gopass: 1.8.6 -> unstable-2019-07-31
Date: Thu, 15 Aug 2019 22:42:30 +0000
Message-ID: <66697.c521822725@nixpkgs.nixlore.dev>
In-Reply-To: <66697@nixpkgs.nixlore.dev>
References: <66697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66697#issuecomment-521822725
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This works for me @colemickens 

```diff
diff --git a/pkgs/tools/security/gopass/default.nix b/pkgs/tools/security/gopass/default.nix
index 25b7a6580ad..0765b16c8a3 100644
--- a/pkgs/tools/security/gopass/default.nix
+++ b/pkgs/tools/security/gopass/default.nix
@@ -3,9 +3,6 @@
 , wl-clipboard, xclip
 , makeWrapper }:
 
-let
-  metadata = import ./metadata.nix;
-in
 buildGoModule rec {
   pname = "gopass";
   version = "8c7b4a250052d401722b6cbf9308b23a3d3d5661";
@@ -20,29 +17,25 @@ buildGoModule rec {
   modSha256 = "0ijj5sc2q9fx94slxxzqnx97f833pk48a0jfvq9dk9y9biszf2q4";
 
   nativeBuildInputs = [ makeWrapper ];
-  DESTDIR = placeholder "out";
-  
+
+  makeFlags = [
+    "PREFIX=${placeholder ''out''}"
+  ];
+
   wrapperPath = with stdenv.lib; makeBinPath ([
     git
     gnupg
     xclip
   ] ++ stdenv.lib.optional stdenv.isLinux wl-clipboard);
 
-  postInstall = ''
-    mkdir -p \
-      $bin/share/bash-completion/completions \
-      $bin/share/zsh/site-functions \
-      $bin/share/fish/vendor_completions.d
-    $bin/bin/gopass completion bash > $bin/share/bash-completion/completions/_gopass
-    $bin/bin/gopass completion zsh  > $bin/share/zsh/site-functions/_gopass
-    $bin/bin/gopass completion fish > $bin/share/fish/vendor_completions.d/gopass.fish
-  '';
-
   postFixup = ''
-    wrapProgram $bin/bin/gopass \
+    wrapProgram $out/bin/gopass \
       --prefix PATH : "${wrapperPath}"
   '';
 
+  # Use makefile installPhase for completions
+  installPhase = null;
+
   meta = with stdenv.lib; {
     description     = "The slightly more awesome Standard Unix Password Manager for Teams. Written in Go.";
     homepage        = https://www.gopass.pw/;
