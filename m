From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/62] ena: 20160629 -> 1.2.0
Date: Tue, 29 Aug 2017 15:12:34 +0000
Message-ID: <28690.patch.be17a1c5254a@nixpkgs.nixlore.dev>
In-Reply-To: <28690@nixpkgs.nixlore.dev>
References: <28690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28690/commits/be17a1c5254a34625345cd5edcc8eca711b6da1e
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/ena/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/os-specific/linux/ena/default.nix b/pkgs/os-specific/linux/ena/default.nix
index d3db8ca7d431..d293e2769993 100644
--- a/pkgs/os-specific/linux/ena/default.nix
+++ b/pkgs/os-specific/linux/ena/default.nix
@@ -1,13 +1,14 @@
 { lib, stdenv, fetchFromGitHub, kernel, kmod }:
 
 stdenv.mkDerivation rec {
-  name = "ena-20160629-${kernel.version}";
+  version = "1.2.0";
+  name = "ena-${version}-${kernel.version}";
 
   src = fetchFromGitHub {
     owner = "amzn";
     repo = "amzn-drivers";
-    rev = "b594ac1ea9e0c70e8e95803a0cfd9f5f06ac097e";
-    sha256 = "03w6xgv3lfn28n38mj9cdi3px5zjyrbxnflpd3ggivkv6grf9fp7";
+    rev = "ena_linux_${version}";
+    sha256 = "0m0jqd6gyk4r43w6p5dvp1djg2qgvyhnzmg53sszlh55mlgla714";
   };
 
   hardeningDisable = [ "pic" ];
