From: "Drew Hess" <src@drewhess.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] libnet: add 1.1.6.
Date: Mon, 15 Jan 2018 06:42:50 +0000
Message-ID: <33886.patch.56b45dfd3939@nixpkgs.nixlore.dev>
In-Reply-To: <33886@nixpkgs.nixlore.dev>
References: <33886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33886/commits/56b45dfd393966fb7a2e773d03b1e31245d180a7
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libnet/1.1.nix | 30 +++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |  2 ++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/development/libraries/libnet/1.1.nix

diff --git a/pkgs/development/libraries/libnet/1.1.nix b/pkgs/development/libraries/libnet/1.1.nix
new file mode 100644
index 000000000000..2392b7c3ee7f
--- /dev/null
+++ b/pkgs/development/libraries/libnet/1.1.nix
@@ -0,0 +1,30 @@
+{ stdenv, fetchurl }:
+
+let
+
+in
+stdenv.mkDerivation rec {
+  name = "libnet-${version}";
+  version = "1.1.6";
+
+  src = fetchurl {
+    url = "mirror://sourceforge/libnet-dev/${name}.tar.gz";
+    sha256 = "0yj6xjk1wwfhqsfjf32hw5jcjvf86f22d84kzirbddn44mcbp4nk";
+  };
+
+  configureFlags = [
+    "--localstatedir=/var"
+    "--sysconfdir=/etc"
+  ];
+
+  installFlags = [
+    "sysconfdir=\${out}/etc"
+  ];
+
+  meta = with stdenv.lib; {
+    homepage = https://github.com/sam-github/libnet;
+    description = "Portable framework for low-level network packet construction";
+    licenses = [ licenses.bsd2 licenses.bsd3 ];
+    platforms = platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2fa9aa28fdc0..57497c7ae44a 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9739,6 +9739,8 @@ with pkgs;
 
   libnet = callPackage ../development/libraries/libnet { };
 
+  libnet_1_1 = callPackage ../development/libraries/libnet/1.1.nix { };
+
   libnetfilter_conntrack = callPackage ../development/libraries/libnetfilter_conntrack { };
 
   libnetfilter_cthelper = callPackage ../development/libraries/libnetfilter_cthelper { };
