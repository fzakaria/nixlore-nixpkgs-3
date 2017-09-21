From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] assh: add openssh to PATH
Date: Thu, 21 Sep 2017 20:24:45 +0000
Message-ID: <29648.patch.81569ecd722c@nixpkgs.nixlore.dev>
In-Reply-To: <29648@nixpkgs.nixlore.dev>
References: <29648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29648/commits/81569ecd722c466d3753caef0806adb12b8f3595
X-GitHub-Login: zzamboni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/assh/default.nix | 7 ++++++-
 1 file changed, 6 insertions(+), 1 deletion(-)

diff --git a/pkgs/tools/networking/assh/default.nix b/pkgs/tools/networking/assh/default.nix
index bbed205cce85..1de87e07e049 100644
--- a/pkgs/tools/networking/assh/default.nix
+++ b/pkgs/tools/networking/assh/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, buildGoPackage, fetchFromGitHub }:
+{ stdenv, lib, buildGoPackage, fetchFromGitHub, openssh, makeWrapper }:
 
 buildGoPackage rec {
   name = "assh-${version}";
@@ -7,8 +7,13 @@ buildGoPackage rec {
   goPackagePath = "github.com/moul/advanced-ssh-config";
   subPackages = [ "cmd/assh" ];
 
+  nativeBuildInputs = [ makeWrapper ];
+
   postInstall = stdenv.lib.optionalString (stdenv.isDarwin) ''
     install_name_tool -delete_rpath $out/lib $bin/bin/assh
+  '' + ''
+    wrapProgram "$bin/bin/assh" \
+      --prefix PATH : ${openssh}/bin
   '';
 
   src = fetchFromGitHub {
