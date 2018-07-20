From: "Vladyslav Mykhailichenko" <dywedir@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elvish: 0.11 -> 0.12
Date: Fri, 20 Jul 2018 19:43:13 +0000
Message-ID: <43861.patch.88cdecf34cbc@nixpkgs.nixlore.dev>
In-Reply-To: <43861@nixpkgs.nixlore.dev>
References: <43861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43861/commits/88cdecf34cbcd87b9435098edf4f23797280bb66
X-GitHub-Login: dywedir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/shells/elvish/default.nix | 9 +++++----
 1 file changed, 5 insertions(+), 4 deletions(-)

diff --git a/pkgs/shells/elvish/default.nix b/pkgs/shells/elvish/default.nix
index 086fca480bb3..dc7133e988fa 100644
--- a/pkgs/shells/elvish/default.nix
+++ b/pkgs/shells/elvish/default.nix
@@ -1,21 +1,22 @@
-{ stdenv, lib, buildGoPackage, fetchFromGitHub }:
+{ stdenv, buildGoPackage, fetchFromGitHub }:
 
 buildGoPackage rec {
   name = "elvish-${version}";
-  version = "0.11";
+  version = "0.12";
 
   goPackagePath = "github.com/elves/elvish";
+  excludedPackages = [ "website" ];
 
   src = fetchFromGitHub {
     repo = "elvish";
     owner = "elves";
     rev = version;
-    sha256 = "1rzgy1ql381nwsdjgiwv4mdr1xwivnpmzgkdzms8ipn2lbwhff87";
+    sha256 = "1vvbgkpnrnb5aaak4ks45wl0cyp0vbry8bpxl6v2dpmq9x0bscpp";
   };
 
   meta = with stdenv.lib; {
     description = "A friendly and expressive Unix shell";
-    homepage = https://github.com/elves/elvish;
+    homepage = https://elv.sh/;
     license = licenses.bsd2;
     maintainers = with maintainers; [ vrthra ];
     platforms = with platforms; linux ++ darwin;
