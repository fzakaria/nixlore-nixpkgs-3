From: "Robin Gloster" <mail@glob.in>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] linuxPackages.dpdk: disable pic hardening
Date: Wed, 20 Jul 2016 18:54:29 +0000
Message-ID: <17128.patch.878e24b35a40@nixpkgs.nixlore.dev>
In-Reply-To: <17128@nixpkgs.nixlore.dev>
References: <17128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17128/commits/878e24b35a40fcc9c294a31ed0ab0336db914635
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/dpdk/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/dpdk/default.nix b/pkgs/os-specific/linux/dpdk/default.nix
index 479188b365f2..81b3874cb2c9 100644
--- a/pkgs/os-specific/linux/dpdk/default.nix
+++ b/pkgs/os-specific/linux/dpdk/default.nix
@@ -20,6 +20,8 @@ stdenv.mkDerivation rec {
   enableParallelBuilding = true;
   outputs = [ "out" "examples" ];
 
+  hardeningDisable = [ "pic" ];
+
   buildPhase = ''
     make T=x86_64-native-linuxapp-gcc config
     make T=x86_64-native-linuxapp-gcc install
