From: "Philipp Steinpass" <philipp@xndr.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Fixed multiple issues (commit will be squashed).
Date: Tue, 18 Oct 2016 14:57:10 +0000
Message-ID: <19651.patch.59554dd46681@nixpkgs.nixlore.dev>
In-Reply-To: <19651@nixpkgs.nixlore.dev>
References: <19651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19651/commits/59554dd466814b5fbefd5b33699f491f93a38a61
X-GitHub-Login: pstn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/admin/dehydrated/default.nix | 17 ++++++++++-------
 1 file changed, 10 insertions(+), 7 deletions(-)

diff --git a/pkgs/tools/admin/dehydrated/default.nix b/pkgs/tools/admin/dehydrated/default.nix
index b3d197f566d4..59aa3310e5be 100644
--- a/pkgs/tools/admin/dehydrated/default.nix
+++ b/pkgs/tools/admin/dehydrated/default.nix
@@ -1,26 +1,29 @@
-{ stdenv, bash, curl, openssl, makeWrapper, fetchFromGitHub }:
+{ stdenv, bash, coreutils, curl, diffutils, gawk, gnugrep, gnused, openssl, makeWrapper, fetchFromGitHub }:
+let
+  pkgName = "dehydrated";
+  version = "0.3.1";
+in
 stdenv.mkDerivation rec {
-  name = "dehydrated-0.3.1";
+  name = pkgName + "-" + version;
 
   src = fetchFromGitHub {
     owner = "lukas2511";
     repo = "dehydrated";
-    rev = "ec49a4433b48a7bc8f178d06dad3f55cff24bdf3";
+    rev = "v${version}";
     sha256 = "0prg940ykbsfb4w48bc03j5abycg8v7f9rg9x3kcva37y8ml0jsp";
   };
 
   buildInputs = [ makeWrapper ];
+
   installPhase = ''
     mkdir -p $out/bin
     cp -a dehydrated $out/bin
-    cp -a docs $out/
-    cp -a CHANGELOG $out/
-    wrapProgram "$out/bin/dehydrated" --prefix PATH : "${stdenv.lib.makeBinPath [ curl openssl ]}"
+    wrapProgram "$out/bin/dehydrated" --prefix PATH : "${stdenv.lib.makeBinPath [ openssl coreutils gnused gnugrep diffutils curl gawk ]}"
     '';
 
   meta = with stdenv.lib; {
     inherit (src.meta) homepage;
-    description = "This is a client for signing certificates with an ACME-server (currently only provided by letsencrypt) implemented as a relatively simple bash-script.";
+    description = "Letsencrypt/acme client implemented as a shell-script";
     license = licenses.mit;
     platforms = platforms.all;
   };
