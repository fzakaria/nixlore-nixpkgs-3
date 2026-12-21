From: "Stefan Frijters" <sfrijters@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] bpftools: enable strictDeps, enable structuredAttrs
Date: Mon, 21 Dec 2026 06:14:53 +0000
Message-ID: <605356.patch.a173abcaea1f@nixpkgs.nixlore.dev>
In-Reply-To: <605356@nixpkgs.nixlore.dev>
References: <605356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605356/commits/a173abcaea1faf02fd762049630fa854e372682e
X-GitHub-Login: iamanaws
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
