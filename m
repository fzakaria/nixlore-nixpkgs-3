From: "Leon Isenberg" <ljli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] libguestfs: fix perl commands
Date: Sat, 18 Jan 2020 21:57:05 +0000
Message-ID: <77996.patch.38eb6467c31f@nixpkgs.nixlore.dev>
In-Reply-To: <77996@nixpkgs.nixlore.dev>
References: <77996@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77996/commits/38eb6467c31f3cd9a0aa3f3aa968b5709046582f
X-GitHub-Login: ljli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libguestfs/default.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libguestfs/default.nix b/pkgs/development/libraries/libguestfs/default.nix
index 8d480c2d8829..6030954cf1ac 100644
--- a/pkgs/development/libraries/libguestfs/default.nix
+++ b/pkgs/development/libraries/libguestfs/default.nix
@@ -18,13 +18,15 @@ stdenv.mkDerivation rec {
     sha256 = "ad6562c48c38e922a314cb45a90996843d81045595c4917f66b02a6c2dfe8058";
   };
 
+  perlDeps = with perlPackages; [ libintl_perl GetoptLong ModuleBuild SysVirt ];
   nativeBuildInputs = [ autoreconfHook makeWrapper pkgconfig ];
   buildInputs = [
     ncurses cpio gperf jansson
     cdrkit flex bison qemu pcre augeas libxml2 acl libcap libcap_ng libconfig
     systemd fuse yajl libvirt gmp readline file hivex
-    numactl xen libapparmor getopt perlPackages.ModuleBuild
-  ] ++ (with perlPackages; [ perl libintl_perl GetoptLong SysVirt ])
+    numactl xen libapparmor getopt
+    perlPackages.perl
+  ] ++ perlDeps
     ++ (with ocamlPackages; [ ocaml findlib ocamlbuild ocaml_libvirt ocaml_gettext ounit ])
     ++ stdenv.lib.optional javaSupport jdk;
 
@@ -53,6 +55,7 @@ stdenv.mkDerivation rec {
     for bin in $out/bin/*; do
       wrapProgram "$bin" \
         --prefix PATH     : "$out/bin:${hivex}/bin:${qemu}/bin" \
+        --prefix PERL5LIB : "${perlPackages.makePerlPath (perlDeps ++ [ hivex ])}" \
         --prefix PERL5LIB : "$out/${perlPackages.perl.libPrefix}"
     done
   '';
