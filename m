From: "troydm" <d.geurkov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] rtl8192eu: update at 4.4.1.20200122
Date: Thu, 12 Mar 2020 23:49:03 +0000
Message-ID: <82451.patch.65378e1d9b9c@nixpkgs.nixlore.dev>
In-Reply-To: <82451@nixpkgs.nixlore.dev>
References: <82451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82451/commits/65378e1d9b9cdb77c84d685db44c68fa508fbca0
X-GitHub-Login: troydm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/rtl8192eu/default.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/os-specific/linux/rtl8192eu/default.nix b/pkgs/os-specific/linux/rtl8192eu/default.nix
index f24921c7ce67..5bfbc1f13df8 100644
--- a/pkgs/os-specific/linux/rtl8192eu/default.nix
+++ b/pkgs/os-specific/linux/rtl8192eu/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, lib, fetchFromGitHub, kernel }:
+{ stdenv, lib, fetchFromGitHub, kernel, bc }:
 
 with lib;
 
@@ -6,17 +6,19 @@ let modDestDir = "$out/lib/modules/${kernel.modDirVersion}/kernel/drivers/net/wi
 
 in stdenv.mkDerivation rec {
   name = "rtl8192eu-${kernel.version}-${version}";
-  version = "4.4.1.20190319";
+  version = "4.4.1.20200122";
 
   src = fetchFromGitHub {
     owner = "Mange";
     repo = "rtl8192eu-linux-driver";
-    rev = "0a7199b";
-    sha256 = "0xxb8z7fd997ny53bgmf95hyqsmwjplbj6fry0rf65k9x9nggx71";
+    rev = "83b5aff";
+    sha256 = "08c4x4m80la13697nzm1bqfa468sjp4hllvbz1yqgpiphrk35gci";
   };
 
   hardeningDisable = [ "pic" ];
 
+  buildInputs = [ bc ];
+
   nativeBuildInputs = kernel.moduleBuildDependencies;
 
   makeFlags = [ "KSRC=${kernel.dev}/lib/modules/${kernel.modDirVersion}/build" ];
