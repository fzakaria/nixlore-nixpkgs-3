From: "Kimat Boven" <kimat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] openconnect-globalprotect: init at 7.08
Date: Thu, 08 Nov 2018 18:05:27 +0000
Message-ID: <49927.patch.ef09c3d400f7@nixpkgs.nixlore.dev>
In-Reply-To: <49927@nixpkgs.nixlore.dev>
References: <49927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49927/commits/ef09c3d400f7daa7b74341b751e5905aee29a6b7
X-GitHub-Login: kimat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../openconnect-globalprotect/default.nix     | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               | 10 ++++++
 2 files changed, 46 insertions(+)
 create mode 100644 pkgs/tools/networking/openconnect-globalprotect/default.nix

diff --git a/pkgs/tools/networking/openconnect-globalprotect/default.nix b/pkgs/tools/networking/openconnect-globalprotect/default.nix
new file mode 100644
index 000000000000..769abd6abc7d
--- /dev/null
+++ b/pkgs/tools/networking/openconnect-globalprotect/default.nix
@@ -0,0 +1,36 @@
+{ stdenv, autoconf, automake, pkgconfig, libtool, vpnc, openssl ? null, gnutls ? null, gmp, libxml2, stoken, zlib } :
+
+assert (openssl != null) == (gnutls == null);
+
+stdenv.mkDerivation rec {
+  name = "openconnect-globalprotect-7.08";
+
+  src = fetchGit {
+    url = "https://github.com/dlenski/openconnect.git";
+    rev = "2d2da4771acb5acad31102c343372cb1390bbec3";
+    ref = "globalprotect";
+  };
+
+  outputs = [ "out" "dev" ];
+
+  preConfigure = ''
+    ./autogen.sh
+  '';
+
+  configureFlags = [
+    "--with-vpnc-script=${vpnc}/etc/vpnc/vpnc-script"
+    "--disable-nls"
+    "--without-openssl-version-check"
+  ];
+
+  nativeBuildInputs = [ autoconf automake pkgconfig libtool ];
+  propagatedBuildInputs = [ vpnc openssl gnutls gmp libxml2 stoken zlib ];
+
+  meta = {
+    description = "VPN Client for Cisco's AnyConnect SSL VPN";
+    homepage = http://www.infradead.org/openconnect/;
+    license = stdenv.lib.licenses.lgpl21;
+    maintainers = with stdenv.lib.maintainers; [ pradeepchhetri ];
+    platforms = stdenv.lib.platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 49f2a13346a3..38a2288fe8bc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5980,6 +5980,16 @@ with pkgs;
     openssl = null;
   };
 
+  openconnect-globalprotect = openconnect-globalprotect_gnutls;
+
+  openconnect-globalprotect_openssl = callPackage ../tools/networking/openconnect-globalprotect {
+    gnutls = null;
+  };
+
+  openconnect-globalprotect_gnutls = callPackage ../tools/networking/openconnect-globalprotect {
+    openssl = null;
+  };
+
   ding-libs = callPackage ../tools/misc/ding-libs { };
 
   sssd = callPackage ../os-specific/linux/sssd {
