From: =?utf-8?q?Bj=C3=B8rn_Forsman?= <bjorn.forsman@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tcptrack: new package
Date: Sun, 12 May 2013 12:07:35 +0000
Message-ID: <526.patch.df09b7fb5f83@nixpkgs.nixlore.dev>
In-Reply-To: <526@nixpkgs.nixlore.dev>
References: <526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/526/commits/df09b7fb5f8356e700e5f3919c861a484acec412
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

tcptrack is a small libpcap based program (with ncurses UI) for live TCP
connection monitoring.

It seems upstream homepage is down, so download the source code from a
fedora server instead.
---
 .../tools/misc/tcptrack/default.nix           | 20 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 22 insertions(+)
 create mode 100644 pkgs/development/tools/misc/tcptrack/default.nix

diff --git a/pkgs/development/tools/misc/tcptrack/default.nix b/pkgs/development/tools/misc/tcptrack/default.nix
new file mode 100644
index 000000000000..65a67dfc6efc
--- /dev/null
+++ b/pkgs/development/tools/misc/tcptrack/default.nix
@@ -0,0 +1,20 @@
+{ stdenv, fetchurl, ncurses, libpcap }:
+
+stdenv.mkDerivation rec {
+  name = "tcptrack-${version}";
+  version = "1.4.2";
+
+  src = fetchurl {
+    # TODO: find better URL
+    url = http://pkgs.fedoraproject.org/repo/pkgs/tcptrack/tcptrack-1.4.2.tar.gz/dacf71a6b5310caf1203a2171b598610/tcptrack-1.4.2.tar.gz;
+    sha256 = "0jbh20kjaqdiasy5s9dk53dv4vpnbh31kqcmhwz9vi3qqzhv21v6";
+  };
+
+  buildInputs = [ ncurses libpcap ];
+
+  meta = { 
+    description = "libpcap based program for live TCP connection monitoring";
+    homepage = http://www.rhythm.cx/~steve/devel/tcptrack/; # dead link
+    license = stdenv.lib.licenses.lgpl21;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 0b7defa9a229..e5ba985006c1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3414,6 +3414,8 @@ let
 
   swftools = callPackage ../tools/video/swftools { };
 
+  tcptrack = callPackage ../development/tools/misc/tcptrack { };
+
   texinfo413 = callPackage ../development/tools/misc/texinfo/4.13a.nix { };
   texinfo49 = callPackage ../development/tools/misc/texinfo/4.9.nix { };
   texinfo5 = callPackage ../development/tools/misc/texinfo/5.1.nix { };
