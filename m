From: "Kirill Elagin" <kirelagin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] fixup! Tweak cross-compilation of some netbsd stuff
Date: Sat, 02 Nov 2019 23:21:41 +0000
Message-ID: <72639.patch.8e912bcb30c2@nixpkgs.nixlore.dev>
In-Reply-To: <72639@nixpkgs.nixlore.dev>
References: <72639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72639/commits/8e912bcb30c2625b72b71b2d096195868d1bcc43
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/bsd/netbsd/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/bsd/netbsd/default.nix b/pkgs/os-specific/bsd/netbsd/default.nix
index c88f40da2a9e..2d51c11f04a6 100644
--- a/pkgs/os-specific/bsd/netbsd/default.nix
+++ b/pkgs/os-specific/bsd/netbsd/default.nix
@@ -127,9 +127,10 @@ let
     nativeBuildInputs = [ makeMinimal ];
     buildInputs = [ zlib ];
 
-    # for some reason the build system re-runs configure with HOST_CC
+    # the build system re-runs `./configure` with `HOST_CC` (which is their
+    # name for Build CC) as a compiler to make `defs.mk`, which is installed
     depsBuildBuild = [ buildPackages.stdenv.cc ] ++ buildInputs;
-    HOST_CC = "${buildPackages.stdenv.cc}/bin/cc";
+    HOST_CC = "${buildPackages.stdenv.cc.targetPrefix}cc";
 
     # temporarily use gnuinstall for bootstrapping
     # bsdinstall will be built later
@@ -215,7 +216,6 @@ let
     version = "8.0";
     nativeBuildInputs = [ ];
     propagatedBuildInputs = [ compat ];
-    buildInputs = [ stdenv.cc ];
     extraPaths = [
       (fetchNetBSD "lib/libc/gen/fts.c" "8.0" "1a8hmf26242nmv05ipn3ircxb0jqmmi66rh78kkyi9vjwkfl3qn7")
       (fetchNetBSD "lib/libc/include/namespace.h" "8.0" "1sjvh9nw3prnk4rmdwrfsxh6gdb9lmilkn46jcfh3q5c8glqzrd7")
