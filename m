From: "Piotr Bogdan" <ppbogdan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcptraceroute: init at 1.5beta7
Date: Sat, 20 May 2017 18:08:58 +0000
Message-ID: <25943.patch.95c158dbf870@nixpkgs.nixlore.dev>
In-Reply-To: <25943@nixpkgs.nixlore.dev>
References: <25943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25943/commits/95c158dbf8701efe5e0efb5d2181f4589ba6d498
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/tcptraceroute/default.nix      | 28 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 30 insertions(+)
 create mode 100644 pkgs/tools/networking/tcptraceroute/default.nix

diff --git a/pkgs/tools/networking/tcptraceroute/default.nix b/pkgs/tools/networking/tcptraceroute/default.nix
new file mode 100644
index 000000000000..9e13cfc59c1c
--- /dev/null
+++ b/pkgs/tools/networking/tcptraceroute/default.nix
@@ -0,0 +1,28 @@
+{ stdenv , pkgs , fetchurl, libpcap, libnet
+}:
+
+stdenv.mkDerivation rec {
+   pkgname = "tcptraceroute";
+   name = "${pkgname}-${version}";
+   version = "1.5beta7";
+
+   src = fetchurl {
+     url = "https://github.com/mct/${pkgname}/archive/${name}.tar.gz";
+     sha256 = "1rz8bgc6r1isb40awv1siirpr2i1paa2jc1cd3l5pg1m9522xzap";
+   };
+
+   # for reasons unknown --disable-static configure flag doesn't disable static
+   # linking.. we instead override CFLAGS with -static omitted
+   preBuild = ''
+      makeFlagsArray=(CFLAGS=" -g -O2 -Wall")
+   '';
+
+   buildInputs = [ libpcap libnet ];
+
+   meta = {
+     description = "A traceroute implementation using TCP packets.";
+     homepage = https://github.com/mct/tcptraceroute;
+     license = stdenv.lib.licenses.gpl2;
+     maintainers = [ stdenv.lib.maintainers.pbogdan ];
+   };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index d1496eed5d67..1278563fda43 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4229,6 +4229,8 @@ with pkgs;
 
   tcpcrypt = callPackage ../tools/security/tcpcrypt { };
 
+  tcptraceroute = callPackage ../tools/networking/tcptraceroute { };
+
   tboot = callPackage ../tools/security/tboot { };
 
   tcpdump = callPackage ../tools/networking/tcpdump { };
