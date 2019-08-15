From: "Cole Mickens" <cole.mickens@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gopass: 1.8.6 -> unstable-2019-07-31
Date: Thu, 15 Aug 2019 22:16:43 +0000
Message-ID: <66697.patch.6e8c005d013c@nixpkgs.nixlore.dev>
In-Reply-To: <66697@nixpkgs.nixlore.dev>
References: <66697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66697/commits/6e8c005d013ce3cd2025429e55450716e1b2daa8
X-GitHub-Login: colemickens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/gopass/default.nix | 44 +++++++++++++-------------
 1 file changed, 22 insertions(+), 22 deletions(-)

diff --git a/pkgs/tools/security/gopass/default.nix b/pkgs/tools/security/gopass/default.nix
index 41a0d6eb7a5a..c6286c806bbf 100644
--- a/pkgs/tools/security/gopass/default.nix
+++ b/pkgs/tools/security/gopass/default.nix
@@ -1,41 +1,41 @@
-{ stdenv, buildGoPackage, fetchFromGitHub, git, gnupg, xclip, wl-clipboard, makeWrapper }:
+{ stdenv, buildGoModule, fetchFromGitHub
+, git, gnupg
+, wl-clipboard, xclip
+, makeWrapper }:
 
-buildGoPackage rec {
+buildGoModule rec {
   pname = "gopass";
-  version = "1.8.6";
+  version = "8c7b4a250052d401722b6cbf9308b23a3d3d5661";
+  src = fetchFromGitHub {
+    owner = "gopasspw";
+    repo = "gopass";
+    rev = version;
+    sha256 = "1n1xrswypl30vqppw85jsnl412cgpwch35npgsbakkm2lr4z8qja";
+  };
 
   goPackagePath = "github.com/gopasspw/gopass";
+  modSha256 = "0ijj5sc2q9fx94slxxzqnx97f833pk48a0jfvq9dk9y9biszf2q4";
 
   nativeBuildInputs = [ makeWrapper ];
 
-  src = fetchFromGitHub {
-    owner = "gopasspw";
-    repo = pname;
-    rev = "v${version}";
-    sha256 = "0v3sx9hb03bdn4rvsv2r0jzif6p1rx47hrkpsbnwva31k396mck2";
-  };
-
-  wrapperPath = stdenv.lib.makeBinPath ([
+  makeFlags = [
+    "PREFIX=${placeholder ''out''}"
+  ];
+  
+  wrapperPath = with stdenv.lib; makeBinPath ([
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
