From: "curoky" <cccuroky@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ghostscript: fix static builds
Date: Fri, 25 Dec 2026 15:54:30 +0000
Message-ID: <607271.patch.a89f602e92d8@nixpkgs.nixlore.dev>
In-Reply-To: <607271@nixpkgs.nixlore.dev>
References: <607271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607271/commits/a89f602e92d8bd79aff2cb40044040ccef5972c5
X-GitHub-Login: curoky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Static builds failed when building the shared library target (`so` /
`soinstall`) and dynamic drivers with static toolchains.

Default `dynamicDrivers` to `!stdenv.hostPlatform.isStatic`, omit the `so`
build target and use `install` instead of `soinstall` on static hosts, and
skip the `gsc -> gs` symlink and `gsx` check that only exist for shared
builds. Native non-static derivations are unchanged.
---
 pkgs/by-name/gh/ghostscript/package.nix | 23 +++++++++++------------
 1 file changed, 11 insertions(+), 12 deletions(-)

diff --git a/pkgs/by-name/gh/ghostscript/package.nix b/pkgs/by-name/gh/ghostscript/package.nix
index d2aa38476ec9..a2e775e0752e 100644
--- a/pkgs/by-name/gh/ghostscript/package.nix
+++ b/pkgs/by-name/gh/ghostscript/package.nix
@@ -31,7 +31,7 @@
   libx11,
   libxext,
   libxt,
-  dynamicDrivers ? true,
+  dynamicDrivers ? !stdenv.hostPlatform.isStatic,
 
   # for passthru.tests
   graphicsmagick,
@@ -176,17 +176,16 @@ stdenv.mkDerivation (finalAttrs: {
   # make check does nothing useful
   doCheck = false;
 
-  # don't build/install statically linked bin/gs
-  buildFlags = [
-    "so"
-  ]
-  # without -headerpad, the following error occurs on Darwin when compiling with X11 support (as of 10.02.0)
-  # error: install_name_tool: changing install names or rpaths can't be redone for: [...]libgs.dylib.10 (the program must be relinked, and you may need to use -headerpad or -headerpad_max_install_names)
-  ++ lib.optional (x11Support && stdenv.hostPlatform.isDarwin) "LDFLAGS=-headerpad_max_install_names";
-  installTargets = [ "soinstall" ];
+  # don't build/install statically linked bin/gs unless targeting a static host
+  buildFlags =
+    lib.optional (!stdenv.hostPlatform.isStatic) "so"
+    # without -headerpad, the following error occurs on Darwin when compiling with X11 support (as of 10.02.0)
+    # error: install_name_tool: changing install names or rpaths can't be redone for: [...]libgs.dylib.10 (the program must be relinked, and you may need to use -headerpad or -headerpad_max_install_names)
+    ++ lib.optional (x11Support && stdenv.hostPlatform.isDarwin) "LDFLAGS=-headerpad_max_install_names";
+  installTargets = [ (if stdenv.hostPlatform.isStatic then "install" else "soinstall") ];
 
   postInstall = ''
-    ln -s gsc "$out"/bin/gs
+    ${lib.optionalString (!stdenv.hostPlatform.isStatic) ''ln -s gsc "$out"/bin/gs''}
 
     cp -r Resource "$out/share/ghostscript/${finalAttrs.version}"
 
@@ -195,13 +194,13 @@ stdenv.mkDerivation (finalAttrs: {
     ln -s "$fonts/share/fonts" "$out/share/ghostscript/fonts"
   '';
 
-  # validate dynamic linkage
+  # validate linkage
   doInstallCheck = true;
   installCheckPhase = ''
     runHook preInstallCheck
 
     $out/bin/gs --version
-    $out/bin/gsx --version
+    ${lib.optionalString (!stdenv.hostPlatform.isStatic) "$out/bin/gsx --version"}
     pushd examples
     for f in *.{ps,eps,pdf}; do
       echo "Rendering $f"
