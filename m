From: "Danny Wilson" <danny@decube.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/15] Add HAProxy 1.5-dev21 with SSL, works on SmartOS.
Date: Sat, 23 Nov 2013 23:30:05 +0000
Message-ID: <1270.patch.4a6a8b45eaae@nixpkgs.nixlore.dev>
In-Reply-To: <1270@nixpkgs.nixlore.dev>
References: <1270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1270/commits/4a6a8b45eaae391dd53921ea8cbd75779316a053
X-GitHub-Login: vizanto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/haproxy/1.5.nix | 37 +++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 2 files changed, 39 insertions(+)
 create mode 100644 pkgs/tools/networking/haproxy/1.5.nix

diff --git a/pkgs/tools/networking/haproxy/1.5.nix b/pkgs/tools/networking/haproxy/1.5.nix
new file mode 100644
index 000000000000..f968551ddf49
--- /dev/null
+++ b/pkgs/tools/networking/haproxy/1.5.nix
@@ -0,0 +1,37 @@
+{ stdenv, pkgs, fetchurl, openssl }:
+
+stdenv.mkDerivation rec {
+  version = "1.5-dev21";
+  name = "haproxy-${version}";
+
+  src = fetchurl {
+    url = "http://haproxy.1wt.eu/download/1.5/src/devel/${name}.tar.gz";
+    md5 = "c784f55537c8718ed024b2b725cd3770";
+  };
+
+  buildInputs = [ openssl ];
+
+  # TODO: make it work on darwin/bsd as well
+  preConfigure = ''
+    export makeFlags="TARGET=solaris PREFIX=$out USE_OPENSSL=1"
+  '';
+
+  meta = {
+    description = "Reliable, high performance TCP/HTTP load balancer";
+    longDescription = ''
+      HAProxy is a free, very fast and reliable solution offering high
+      availability, load balancing, and proxying for TCP and HTTP-based
+      applications. It is particularly suited for web sites crawling under very
+      high loads while needing persistence or Layer7 processing. Supporting
+      tens of thousands of connections is clearly realistic with todays
+      hardware.
+    '';
+    homepage = http://haproxy.1wt.eu;
+    maintainers = [ stdenv.lib.maintainers.garbas ];
+    platforms = stdenv.lib.platforms.linux;
+    license = [
+       stdenv.lib.licenses.gpl2
+       stdenv.lib.licenses.lgpl21
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index a3a4c94f2439..db939c38c9e1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1080,6 +1080,8 @@ let
 
   haproxy = callPackage ../tools/networking/haproxy { };
 
+  haproxy_1_5 = callPackage ../tools/networking/haproxy/1.5.nix { };
+
   haveged = callPackage ../tools/security/haveged { };
 
   hardlink = callPackage ../tools/system/hardlink { };
