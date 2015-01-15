From: "Tobias Geerinckx-Rice" <tobias.geerinckx.rice@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add netsniff-ng 0.5.9-rc4-40-g5107740: Linux networking toolkit
Date: Thu, 15 Jan 2015 20:03:53 +0000
Message-ID: <5789.patch.2f32d8f84832@nixpkgs.nixlore.dev>
In-Reply-To: <5789@nixpkgs.nixlore.dev>
References: <5789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5789/commits/2f32d8f848320db6834fdec16975f0830ac12d39
X-GitHub-Login: nckx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/netsniff-ng/default.nix | 43 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 2 files changed, 45 insertions(+)
 create mode 100644 pkgs/tools/networking/netsniff-ng/default.nix

diff --git a/pkgs/tools/networking/netsniff-ng/default.nix b/pkgs/tools/networking/netsniff-ng/default.nix
new file mode 100644
index 000000000000..0fa4e2db229b
--- /dev/null
+++ b/pkgs/tools/networking/netsniff-ng/default.nix
@@ -0,0 +1,43 @@
+{ stdenv, fetchFromGitHub, bison, flex, geoip, libnet, libnetfilter_conntrack, libnl
+, libpcap, liburcu, ncurses, perl, pkgconfig, which, zlib }:
+
+stdenv.mkDerivation rec {
+  version = "0.5.9-rc4-40-g5107740";
+  name = "netsniff-ng-${version}";
+
+  src = fetchFromGitHub rec { # Upstream recommends and supports git
+    repo = "netsniff-ng";
+    owner = repo;
+    rev = "5107740603d10feed6104afd75042970cb392843";
+    sha256 = "1z3b7pa5rhz37dhfb1riy1j9lg917bs4z7clqbxm1hzi1x2ln988";
+  };
+
+  # ./configure is not autoGNU but some home-brewn magic
+  preConfigure = "patchShebangs configure";
+  postConfigure = "substituteInPlace Makefile --replace ' tput ' ' true '";
+
+  # FIXME: missing nacl/libcli and a *working* libnetfilter_conntrack
+  # The following tools will be missing: curvetun flowtop mausezahn
+  buildInputs = [ bison flex geoip libnet libnl libnetfilter_conntrack
+    libpcap liburcu ncurses perl pkgconfig which zlib ];
+
+  enableParallelBuilding = true;
+
+  # Tries to install to /etc, but they're more like /share files anyway
+  makeFlags = "PREFIX=$(out) ETCDIR=$(out)/etc";
+
+  meta = with stdenv.lib; {
+    description = "Swiss army knife for daily Linux network plumbing";
+    longDescription = ''
+      netsniff-ng is a free Linux networking toolkit. Its gain of performance
+      is reached by zero-copy mechanisms, so that on packet reception and
+      transmission the kernel does not need to copy packets from kernel space
+      to user space and vice versa. The toolkit can be used for network
+      development and analysis, debugging, auditing or network reconnaissance.
+    '';
+    homepage = http://netsniff-ng.org/;
+    license = with licenses; gpl2;
+    platforms = with platforms; linux;
+    maintainers = with maintainers; [ nckx ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 895977fc4fa7..f32a5a7ae871 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1633,6 +1633,8 @@ let
 
   netperf = callPackage ../applications/networking/netperf { };
 
+  netsniff-ng = callPackage ../tools/networking/netsniff-ng { };
+
   ninka = callPackage ../development/tools/misc/ninka { };
 
   nodejs = callPackage ../development/web/nodejs { };
