From: "Michael Bishop" <michael.bishop@iohk.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/44] fix lz4 cross-build
Date: Sat, 17 Mar 2018 15:42:10 +0000
Message-ID: <37254.patch.a7f951740058@nixpkgs.nixlore.dev>
In-Reply-To: <37254@nixpkgs.nixlore.dev>
References: <37254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37254/commits/a7f951740058dd619cf4d13bb64ec5db6dd8084b
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/compression/lz4/default.nix   |  2 +-
 pkgs/tools/compression/lz4/windows.patch | 12 ++++++++++++
 2 files changed, 13 insertions(+), 1 deletion(-)
 create mode 100644 pkgs/tools/compression/lz4/windows.patch

diff --git a/pkgs/tools/compression/lz4/default.nix b/pkgs/tools/compression/lz4/default.nix
index 04c83fa03fcf..19c54de876ca 100644
--- a/pkgs/tools/compression/lz4/default.nix
+++ b/pkgs/tools/compression/lz4/default.nix
@@ -22,7 +22,7 @@ stdenv.mkDerivation rec {
   doCheck = false; # tests take a very long time
   checkTarget = "test";
 
-  patches = [ ./install-on-freebsd.patch ] ;
+  patches = [ ./install-on-freebsd.patch ./windows.patch ] ;
 
   postInstall = "rm $out/lib/*.a";
 
diff --git a/pkgs/tools/compression/lz4/windows.patch b/pkgs/tools/compression/lz4/windows.patch
new file mode 100644
index 000000000000..8d67ded90766
--- /dev/null
+++ b/pkgs/tools/compression/lz4/windows.patch
@@ -0,0 +1,12 @@
+diff -u -r source-orig/programs/lz4io.c source/programs/lz4io.c
+--- source-orig/programs/lz4io.c	2018-05-09 03:06:04.447422696 -0300
++++ source/programs/lz4io.c	2018-05-09 03:06:21.383557382 -0300
+@@ -66,7 +66,7 @@
+ #  include <io.h>      /* _setmode, _fileno, _get_osfhandle */
+ #  if !defined(__DJGPP__)
+ #    define SET_BINARY_MODE(file) { int unused=_setmode(_fileno(file), _O_BINARY); (void)unused; }
+-#    include <Windows.h> /* DeviceIoControl, HANDLE, FSCTL_SET_SPARSE */
++#    include <windows.h> /* DeviceIoControl, HANDLE, FSCTL_SET_SPARSE */
+ #    define SET_SPARSE_FILE_MODE(file) { DWORD dw; DeviceIoControl((HANDLE) _get_osfhandle(_fileno(file)), FSCTL_SET_SPARSE, 0, 0, 0, 0, &dw, 0); }
+ #    if defined(_MSC_VER) && (_MSC_VER >= 1400)  /* Avoid MSVC fseek()'s 2GiB barrier */
+ #      define fseek _fseeki64
