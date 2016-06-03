From: "Ruslan Babayev" <ruslan@babayev.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pktgen: build with the same CFLAGS as dpdk
Date: Fri, 03 Jun 2016 18:02:27 +0000
Message-ID: <15962.patch.ff8362aeb48d@nixpkgs.nixlore.dev>
In-Reply-To: <15962@nixpkgs.nixlore.dev>
References: <15962@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15962/commits/ff8362aeb48d9ea54a9f21c38f53e641d75e1d5e
X-GitHub-Login: abuibrahim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/pktgen/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/os-specific/linux/pktgen/default.nix b/pkgs/os-specific/linux/pktgen/default.nix
index 56ef935920b8..456e9a4679ce 100644
--- a/pkgs/os-specific/linux/pktgen/default.nix
+++ b/pkgs/os-specific/linux/pktgen/default.nix
@@ -16,6 +16,8 @@ stdenv.mkDerivation rec {
 
   enableParallelBuilding = true;
 
+  NIX_CFLAGS_COMPILE = [ "-march=core2" ];
+
   patchPhase = ''
     sed -i -e s:/usr/local:$out:g lib/lua/src/luaconf.h
     sed -i -e s:/usr/bin/lscpu:${utillinux}/bin/lscpu:g lib/common/wr_lscpu.h
