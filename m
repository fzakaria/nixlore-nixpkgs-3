From: "Ilya Novoselov" <ilya.novoselov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] live555: added package
Date: Mon, 26 Oct 2015 13:43:20 +0000
Message-ID: <10624.patch.2d8c231bb824@nixpkgs.nixlore.dev>
In-Reply-To: <10624@nixpkgs.nixlore.dev>
References: <10624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10624/commits/2d8c231bb8249fb5911c19ac060c8dae3503885d
X-GitHub-Login: nullie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../development/libraries/live555/default.nix | 36 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 38 insertions(+)
 create mode 100644 pkgs/development/libraries/live555/default.nix

diff --git a/pkgs/development/libraries/live555/default.nix b/pkgs/development/libraries/live555/default.nix
new file mode 100644
index 000000000000..ea88233812bb
--- /dev/null
+++ b/pkgs/development/libraries/live555/default.nix
@@ -0,0 +1,36 @@
+{ stdenv, fetchurl }:
+
+# Based on https://projects.archlinux.org/svntogit/packages.git/tree/trunk/PKGBUILD
+
+stdenv.mkDerivation rec {
+  name = "live555-2015.10.12";
+
+  src = fetchurl {
+    url = "http://www.live555.com/liveMedia/public/live.2015.10.12.tar.gz";
+    md5 = "bcbe18f0b4eb65ee0157333684d6c551";
+  };
+
+  buildInputs = [];
+
+  configurePhase = ''
+    sed \
+      -e 's/$(INCLUDES) -I. -O2 -DSOCKLEN_T/$(INCLUDES) -I. -O2 -I. -fPIC -DRTSPCLIENT_SYNCHRONOUS_INTERFACE=1 -DSOCKLEN_T/g' \
+      -i config.linux
+     ./genMakefiles linux
+  '';
+
+  installPhase = ''
+    for dir in BasicUsageEnvironment groupsock liveMedia UsageEnvironment; do
+      install -dm755 $out/{bin,lib,include/$dir}
+      install -m644 $dir/*.a "$out/lib"
+      install -m644 $dir/include/*.h* "$out/include/$dir"
+    done
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Set of C++ libraries for multimedia streaming, using open standard protocols (RTP/RTCP, RTSP, SIP)";
+    homepage = http://www.live555.com/liveMedia/;
+    license = licenses.lgpl21Plus;
+    platforms = platforms.linux;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 72e6f9ca7260..4bdd0c83af5c 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -7578,6 +7578,8 @@ let
 
   liquidfun = callPackage ../development/libraries/liquidfun { };
 
+  live555 = callPackage ../development/libraries/live555 { };
+
   log4cpp = callPackage ../development/libraries/log4cpp { };
 
   log4cxx = callPackage ../development/libraries/log4cxx { };
