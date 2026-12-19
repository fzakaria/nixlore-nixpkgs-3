From: "Ihar Hrachyshka" <ihar.hrachyshka@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] dpdk: enable AF_XDP driver
Date: Sat, 19 Dec 2026 23:54:31 +0000
Message-ID: <604857.patch.f6447b57051d@nixpkgs.nixlore.dev>
In-Reply-To: <604857@nixpkgs.nixlore.dev>
References: <604857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604857/commits/f6447b57051d0848d415f4435d744d2cf0331e7f
X-GitHub-Login: booxter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/dp/dpdk/package.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/by-name/dp/dpdk/package.nix b/pkgs/by-name/dp/dpdk/package.nix
index 47f81e10feae..095cad7123cf 100644
--- a/pkgs/by-name/dp/dpdk/package.nix
+++ b/pkgs/by-name/dp/dpdk/package.nix
@@ -10,6 +10,7 @@
   libbsd,
   numactl,
   libbpf,
+  xdp-tools,
   zlib,
   elfutils,
   intel-ipsec-mb,
@@ -57,6 +58,7 @@ stdenv.mkDerivation (finalAttrs: {
   buildInputs = [
     jansson
     libbpf
+    xdp-tools
     elfutils
     libpcap
     numactl
