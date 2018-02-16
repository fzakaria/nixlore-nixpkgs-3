From: "Bignaux Ronan" <ronan@aimao.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] fixes for PR
Date: Fri, 16 Feb 2018 14:07:51 +0000
Message-ID: <35039.patch.8986a9a3fef8@nixpkgs.nixlore.dev>
In-Reply-To: <35039@nixpkgs.nixlore.dev>
References: <35039@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35039/commits/8986a9a3fef894dfb8d21e58161bd7f5bb9a42fc
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/z88dk/default.nix | 11 +++++------
 1 file changed, 5 insertions(+), 6 deletions(-)

diff --git a/pkgs/development/compilers/z88dk/default.nix b/pkgs/development/compilers/z88dk/default.nix
index 71975ff81173..2cb64d5c22b1 100644
--- a/pkgs/development/compilers/z88dk/default.nix
+++ b/pkgs/development/compilers/z88dk/default.nix
@@ -2,16 +2,15 @@
 
 stdenv.mkDerivation rec {
 
-  pname = "z88dk";
-  version = "20180217";
+  repo = "z88dk";
+  version = "unstable-2018-02-17";
   rev = "49a7c6032b2675af742f5b0b3aa5bd5260bdd814";
   short_rev = "${builtins.substring 0 7 rev}";
-  name = "${pname}-${version}-${short_rev}";
+  name = "${repo}-${version}";
 
   src = fetchFromGitHub {
+    inherit rev repo;
     owner = "z88dk";
-    repo  = "${pname}";
-    rev = "${rev}";
     sha256 = "0jd312jcl0rqn15c2nbllpqz2x67hwvkhlz2smbqjyv8mrbhqbcc";
   };
 
@@ -19,7 +18,7 @@ stdenv.mkDerivation rec {
     homepage    = https://www.z88dk.org;
     description = "z80 Development Kit";
     license     = "Clarified-Artistic";
-    maintainers = [ maintainers.genesis ];
+    maintainers = [ maintainers.bignaux ];
     platforms = platforms.linux;
   };
 
