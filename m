From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] openvswitch-dpdk: add libbpf dependency
Date: Sat, 19 Dec 2026 23:54:30 +0000
Message-ID: <604857.patch.2e32a5658d7a@nixpkgs.nixlore.dev>
In-Reply-To: <604857@nixpkgs.nixlore.dev>
References: <604857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604857/commits/2e32a5658d7ad954d469024e482c5be63d95f601
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/op/openvswitch/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/op/openvswitch/package.nix b/pkgs/by-name/op/openvswitch/package.nix
index b5e45a50d0dc..c6fb712f81eb 100644
--- a/pkgs/by-name/op/openvswitch/package.nix
+++ b/pkgs/by-name/op/openvswitch/package.nix
@@ -13,6 +13,7 @@
   installShellFiles,
   iproute2,
   libcap_ng,
+  libbpf,
   libpcap,
   libtool,
   makeWrapper,
@@ -79,6 +80,7 @@ stdenv.mkDerivation (finalAttrs: {
   ]
   ++ (lib.optionals withDPDK [
     dpdk
+    libbpf
     numactl
     libpcap
   ]);
