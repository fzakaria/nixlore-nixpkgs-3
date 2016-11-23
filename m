From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] linuxPackages.dpdk: 16.07 -> 16.11
Date: Wed, 23 Nov 2016 05:26:06 +0000
Message-ID: <20642.patch.02008c0ac8ba@nixpkgs.nixlore.dev>
In-Reply-To: <20642@nixpkgs.nixlore.dev>
References: <20642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20642/commits/02008c0ac8ba9fc6733155168dcdf8f77e7af4a3
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested with

> nix-build -A linuxPackages.dpdk -A linuxPackages_latest.dpdk

Fixes build against recent kernels
---
 pkgs/os-specific/linux/dpdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/dpdk/default.nix b/pkgs/os-specific/linux/dpdk/default.nix
index 0f55fa963a42..192e26be1b79 100644
--- a/pkgs/os-specific/linux/dpdk/default.nix
+++ b/pkgs/os-specific/linux/dpdk/default.nix
@@ -4,11 +4,11 @@ assert lib.versionAtLeast kernel.version "3.18";
 
 stdenv.mkDerivation rec {
   name = "dpdk-${version}-${kernel.version}";
-  version = "16.07";
+  version = "16.11";
 
   src = fetchurl {
     url = "http://dpdk.org/browse/dpdk/snapshot/dpdk-${version}.tar.gz";
-    sha256 = "1sgh55w3xpc0lb70s74cbyryxdjijk1fbv9b25jy8ms3lxaj966c";
+    sha256 = "002wnkhfm0dqsapvfhd9mbzrz4pfsibvlkjzvs5x4y2c5dab7640";
   };
 
   buildInputs = [ pkgconfig libvirt ];
