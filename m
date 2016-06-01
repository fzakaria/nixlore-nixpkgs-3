From: "Ruslan Babayev" <ruslan@babayev.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] dpdk: move apps to examples output
Date: Wed, 01 Jun 2016 23:52:12 +0000
Message-ID: <15912.patch.cbe5891fcb76@nixpkgs.nixlore.dev>
In-Reply-To: <15912@nixpkgs.nixlore.dev>
References: <15912@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15912/commits/cbe5891fcb76fef7de214ca1fbd8c4f6d5b769fb
X-GitHub-Login: abuibrahim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/dpdk/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/dpdk/default.nix b/pkgs/os-specific/linux/dpdk/default.nix
index 5781fee7ec45..a2657682f5d0 100644
--- a/pkgs/os-specific/linux/dpdk/default.nix
+++ b/pkgs/os-specific/linux/dpdk/default.nix
@@ -30,10 +30,10 @@ stdenv.mkDerivation rec {
 
   installPhase = ''
     mkdir $out
-    cp -pr x86_64-native-linuxapp-gcc/{app,lib,include,kmod} $out/
+    cp -pr x86_64-native-linuxapp-gcc/{lib,include,kmod} $out/
 
     mkdir -p $examples/bin
-    find examples -type f -executable -exec cp {} $examples/bin \;
+    find examples ${RTE_TARGET}/app -type f -executable -exec cp {} $examples/bin \;
   '';
 
   meta = with stdenv.lib; {
