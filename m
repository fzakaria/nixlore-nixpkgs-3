From: "Danny Wilson" <danny@decube.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/31] Tinc 1.1-git: user friendlier and works on SmartOS
Date: Thu, 03 Apr 2014 17:17:11 +0000
Message-ID: <2117.patch.403c4bca79ae@nixpkgs.nixlore.dev>
In-Reply-To: <2117@nixpkgs.nixlore.dev>
References: <2117@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2117/commits/403c4bca79ae668c19b38e7e820eeb972da9b7a9
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/tinc/1.1-git.nix | 36 ++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix        |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/tools/networking/tinc/1.1-git.nix

diff --git a/pkgs/tools/networking/tinc/1.1-git.nix b/pkgs/tools/networking/tinc/1.1-git.nix
new file mode 100644
index 000000000000..a632dc5e28e4
--- /dev/null
+++ b/pkgs/tools/networking/tinc/1.1-git.nix
@@ -0,0 +1,36 @@
+{ stdenv, fetchgit, libtool, lzo, openssl, zlib, ncurses, readline, autoconf, automake, gcc, gettext, texinfo}:
+
+stdenv.mkDerivation rec {
+  version = "1.1-git";
+  name = "tinc-${version}";
+
+  src = fetchgit {
+  	url = "https://github.com/gsliepen/tinc.git";
+  	rev = "ef8efdfff1de2b18092f9d4f383e3f2898bf86cd";
+  };
+
+  buildInputs = [ ncurses zlib libtool lzo readline openssl autoconf automake gcc gettext texinfo];
+
+  preConfigure = ''
+    sed -i -e "s/AM_PATH_LIBGCRYPT/#AM_PATH_LIBGCRYPT/g" configure.ac
+    sed -i -e "s/@LIBGCRYPT_LIBS@/#/g" src/Makefile.am
+    autoreconf -fsi
+  '';
+
+  configureFlags = ''
+    --localstatedir=/var
+    --sysconfdir=/etc
+  '';
+
+  meta = {
+    description = "VPN daemon with full mesh routing";
+    longDescription = ''
+      tinc is a Virtual Private Network (VPN) daemon that uses tunnelling and
+      encryption to create a secure private network between hosts on the
+      Internet.  It features full mesh routing, as well as encryption,
+      authentication, compression and ethernet bridging.
+    '';
+    homepage="http://www.tinc-vpn.org/";
+    license = stdenv.lib.licenses.gpl2Plus;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index df25e7dec5c5..168753fc3957 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -2032,6 +2032,8 @@ let
 
   tinc = callPackage ../tools/networking/tinc { };
 
+  tinc_1_1 = callPackage ../tools/networking/tinc/1.1-git.nix { };
+
   tiny8086 = callPackage ../applications/virtualization/8086tiny { };
 
   tmpwatch = callPackage ../tools/misc/tmpwatch  { };
