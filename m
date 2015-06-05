From: "Rok Garbas" <rok@garbas.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] cygwin: make coreutils build on cygwin
Date: Fri, 05 Jun 2015 00:21:37 +0000
Message-ID: <8183.patch.a84e6336bd18@nixpkgs.nixlore.dev>
In-Reply-To: <8183@nixpkgs.nixlore.dev>
References: <8183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8183/commits/a84e6336bd185238d47ea94895660d49149559d5
X-GitHub-Login: garbas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/coreutils/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/coreutils/default.nix b/pkgs/tools/misc/coreutils/default.nix
index f8dda538fd7b..c65ed30dd71b 100644
--- a/pkgs/tools/misc/coreutils/default.nix
+++ b/pkgs/tools/misc/coreutils/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchurl, perl, gmp ? null
 , aclSupport ? false, acl ? null
 , selinuxSupport? false, libselinux ? null, libsepol ? null
-, autoconf, automake114x
+, autoconf, automake114x, texinfo
 }:
 
 assert aclSupport -> acl != null;
@@ -29,7 +29,7 @@ let
     nativeBuildInputs = [ perl ];
     buildInputs = [ gmp ]
       ++ optional aclSupport acl
-      ++ optionals stdenv.isCygwin [ autoconf automake114x ]   # due to patch
+      ++ optionals stdenv.isCygwin [ autoconf automake114x texinfo ]   # due to patch
       ++ optionals selinuxSupport [ libselinux libsepol ];
 
     crossAttrs = {
