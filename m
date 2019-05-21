From: =?utf-8?q?L=C3=A1szl=C3=B3_Vask=C3=B3?= <vlaci@balabit.hu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] mutlipath-tools: sed magic -> patch file
Date: Tue, 21 May 2019 18:39:08 +0000
Message-ID: <61828.patch.19742499726b@nixpkgs.nixlore.dev>
In-Reply-To: <61828@nixpkgs.nixlore.dev>
References: <61828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61828/commits/19742499726b7bf174d8901a445395e0b01711ee
X-GitHub-Login: vlaci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

NOTES:
 - `DEFAULT_MULTIPATHDIR` is set via adjusted make variables.
 - `DESTDIR` to `prefix` doesn't do anything so it was dropped. In
   previous versions there were some entries where it matched. E.g. in
   0.5.0 it updated `kpartx/Makefile` with:

    -       $(INSTALL_PROGRAM) -d $(DESTDIR)/etc/udev/rules.d
    -       $(INSTALL_PROGRAM) -m 644 kpartx.rules $(DESTDIR)/etc/udev/rules.d/
    +       $(INSTALL_PROGRAM) -d $(prefix)/etc/udev/rules.d
    +       $(INSTALL_PROGRAM) -m 644 kpartx.rules $(prefix)/etc/udev/rules.d/

   This is no longer needed as udev rules are correctly placed in recent
   versions.
 - Updating `GZIP` variable never worked as the pattern doesn't match
   because there are multiple spaces before the equal sign in
   `Makefile.vars`. This was dropped.
---
 pkgs/os-specific/linux/multipath-tools/default.nix  | 12 +++---------
 .../linux/multipath-tools/fix-paths.patch           | 13 +++++++++++++
 2 files changed, 16 insertions(+), 9 deletions(-)
 create mode 100644 pkgs/os-specific/linux/multipath-tools/fix-paths.patch

diff --git a/pkgs/os-specific/linux/multipath-tools/default.nix b/pkgs/os-specific/linux/multipath-tools/default.nix
index 14996fd76be5..1f2b08261faa 100644
--- a/pkgs/os-specific/linux/multipath-tools/default.nix
+++ b/pkgs/os-specific/linux/multipath-tools/default.nix
@@ -10,15 +10,9 @@ stdenv.mkDerivation rec {
     sha256 = "159hxvbk9kh1qay9x04w0gsqzg0hkl5yghfc1wi9kv2n5pcwbkpm";
   };
 
-  postPatch = ''
-    sed -i -re '
-      s,^( *#define +DEFAULT_MULTIPATHDIR\>).*,\1 "'"$out/lib/multipath"'",
-    ' libmultipath/defaults.h
-    sed -i -e 's,\$(DESTDIR)/\(usr/\)\?,$(prefix)/,g' \
-      kpartx/Makefile libmpathpersist/Makefile
-    sed -i -e "s,GZIP = .*, GZIP = gzip -9n -c," \
-      Makefile.inc
-  '';
+  patches = [
+    ./fix-paths.patch
+  ];
 
   nativeBuildInputs = [ gzip ];
   buildInputs = [ systemd lvm2 libaio readline liburcu ];
diff --git a/pkgs/os-specific/linux/multipath-tools/fix-paths.patch b/pkgs/os-specific/linux/multipath-tools/fix-paths.patch
new file mode 100644
index 000000000000..fb1c12e2642d
--- /dev/null
+++ b/pkgs/os-specific/linux/multipath-tools/fix-paths.patch
@@ -0,0 +1,13 @@
+diff --git a/Makefile.inc b/Makefile.inc
+index 3e8635ff..73e278d4 100644
+--- a/Makefile.inc
++++ b/Makefile.inc
+@@ -63,7 +63,7 @@ INSTALL_PROGRAM = install
+ OPTFLAGS     = -Wunused -Wstrict-prototypes -O2 -g -pipe -Wformat-security -Wall \
+ 		-Wp,-D_FORTIFY_SOURCE=2 -fexceptions -fstack-protector --param=ssp-buffer-size=4
+ 
+-CFLAGS	     = $(OPTFLAGS) -fPIC -DLIB_STRING=\"${LIB}\" -DRUN_DIR=\"${RUN}\"
++CFLAGS	     = $(OPTFLAGS) -fPIC -DLIB_STRING=\"${syslibdir}\" -DRUN_DIR=\"${RUN}\"
+ SHARED_FLAGS = -shared
+ 
+ %.o:	%.c
