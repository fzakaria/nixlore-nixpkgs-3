From: "Rahul Gopinath" <rahul@gopinath.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] opendoas: init at 0.3.2
Date: Sat, 02 Jul 2016 19:12:28 +0000
Message-ID: <16667.patch.219eba32d266@nixpkgs.nixlore.dev>
In-Reply-To: <16667@nixpkgs.nixlore.dev>
References: <16667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16667/commits/219eba32d2668d786057fb986631b5670dfdab76
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/opendoas/default.nix | 48 ++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix          |  2 +
 2 files changed, 50 insertions(+)
 create mode 100644 pkgs/tools/security/opendoas/default.nix

diff --git a/pkgs/tools/security/opendoas/default.nix b/pkgs/tools/security/opendoas/default.nix
new file mode 100644
index 000000000000..35ebffcdf3b7
--- /dev/null
+++ b/pkgs/tools/security/opendoas/default.nix
@@ -0,0 +1,48 @@
+{ stdenv, lib, fetchFromGitHub, coreutils, pamSupport ? "yes", pam , bison, sudo, utillinux }:
+
+stdenv.mkDerivation rec {
+  name = "opendoas-${version}";
+  version = "0.3.2";
+
+  src = fetchFromGitHub {
+    owner = "Duncaen";
+    repo = "OpenDoas";
+    rev = "v${version}";
+    sha256 = "1m3w6ky9pq79ha53fnz8fzc2758wnh2s5dcm6dcm0vj7lrr5a65b";
+  };
+
+  buildInputs = [ coreutils bison utillinux ] ++ lib.optionals (pamSupport != null) [ pam ];
+
+  makeFlags = [
+    "BINOWN="
+    "BINGRP="
+    "DESTDIR="
+    "BINDIR=$(out)/bin"
+    "MANDIR=$(out)/share/man"
+    "PAMDIR=$(out)/etc"
+  ];
+
+  configurePhase = "./configure --prefix=$out " + lib.optionalString (pamSupport == null) "--without-pam";
+
+  enableParallelBuilding = true;
+
+  postPatch = ''
+    grep -lr '/s\?bin/' | xargs sed -i \
+      -e 's|/bin/mount|${utillinux}/bin/mount|' \
+      -e 's|/bin/umount|${utillinux}/bin/umount|' \
+      -e 's|/bin/cp|${coreutils}/bin/cp|' \
+      -e 's|/bin/mv|${coreutils}/bin/mv|' \
+      -e 's|/bin/chown|${coreutils}/bin/chown|' \
+      -e 's|/bin/date|${coreutils}/bin/date|' \
+      -e 's|/usr/bin/sudo|/var/setuid-wrappers/sudo|'
+  '';
+
+
+  meta = with stdenv.lib; {
+    inherit (src.meta) homepage;
+    description = "A command to run commands as root";
+    license = licenses.bsd2;
+    maintainers = [ maintainers.vrthra ];
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 98da5f419933..69fc4b2a523c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3444,6 +3444,8 @@ in
 
   sudo = callPackage ../tools/security/sudo { };
 
+  opendoas = callPackage ../tools/security/opendoas { };
+
   suidChroot = callPackage ../tools/system/suid-chroot { };
 
   sundtek = callPackage ../misc/drivers/sundtek { };
