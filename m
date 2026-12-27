From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] bpftools: enable strictDeps, enable structuredAttrs
Date: Sun, 27 Dec 2026 00:45:30 +0000
Message-ID: <607833.patch.a173abcaea1f@nixpkgs.nixlore.dev>
In-Reply-To: <607833@nixpkgs.nixlore.dev>
References: <607833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607833/commits/a173abcaea1faf02fd762049630fa854e372682e
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/bp/bpftools/package.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/by-name/bp/bpftools/package.nix b/pkgs/by-name/bp/bpftools/package.nix
index 42bfc297719b..de1b594812b0 100644
--- a/pkgs/by-name/bp/bpftools/package.nix
+++ b/pkgs/by-name/bp/bpftools/package.nix
@@ -47,6 +47,8 @@ stdenv.mkDerivation (finalAttrs: {
     readline
   ];
 
+  strictDeps = true;
+
   preConfigure = ''
     patchShebangs scripts/bpf_doc.py
 
@@ -72,6 +74,8 @@ stdenv.mkDerivation (finalAttrs: {
     install -Dm755 -t $out/bin bpf_dbg
   '';
 
+  __structuredAttrs = true;
+
   meta = {
     homepage = "https://github.com/libbpf/bpftool";
     description = "Debugging/program analysis tools for the eBPF subsystem";
