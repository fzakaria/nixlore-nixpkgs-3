From: "Jaka Hudoklin" <jakahudoklin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add tun2socks
Date: Sun, 12 Jan 2014 22:12:25 +0000
Message-ID: <1504.patch.c2de46caaa47@nixpkgs.nixlore.dev>
In-Reply-To: <1504@nixpkgs.nixlore.dev>
References: <1504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1504/commits/c2de46caaa47d656f30cca387e48235531433827
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/tun2socks/default.nix | 23 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 25 insertions(+)
 create mode 100644 pkgs/tools/security/tun2socks/default.nix

diff --git a/pkgs/tools/security/tun2socks/default.nix b/pkgs/tools/security/tun2socks/default.nix
new file mode 100644
index 000000000000..622c4fac2fb0
--- /dev/null
+++ b/pkgs/tools/security/tun2socks/default.nix
@@ -0,0 +1,23 @@
+{ stdenv, fetchurl, cmake }:
+
+stdenv.mkDerivation rec {
+  name = "tun2socks-${version}";
+  version = "1.999.128";
+
+  src = fetchurl {
+    url = "http://badvpn.googlecode.com/files/badvpn-${version}.tar.bz2";
+    sha1 = "a932f4791ade68cb9e113eced2d5661c9b796bf1";
+  };
+
+  buildInputs = [ cmake ];
+
+  cmakeFlags = "-DBUILD_NOTHING_BY_DEFAULT=1 -DBUILD_TUN2SOCKS=1";
+
+  meta = with stdenv.lib; {
+    description = "tun2socks is used to 'socksify' TCP (IPv4 and IPv6) connections at the network layer.";
+    homepage = http://code.google.com/p/badvpn/wiki/tun2socks;
+    platforms = platforms.unix;
+    maintainers = [ maintainers.offline ];
+    license = licenses.bsd3;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 6617d385c0eb..9e977798fa86 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1963,6 +1963,8 @@ let
 
   ttysnoop = callPackage ../os-specific/linux/ttysnoop {};
 
+  tun2socks = callPackage ../tools/security/tun2socks { };
+
   twitterBootstrap = callPackage ../development/web/twitter-bootstrap {};
 
   txt2man = callPackage ../tools/misc/txt2man { };
