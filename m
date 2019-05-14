From: "Andreas Wiese" <aw-nixos@meterriblecrew.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] microcodeIntel: 20190312 -> 20190514
Date: Tue, 14 May 2019 21:43:47 +0000
Message-ID: <61518.patch.003a31eec9db@nixpkgs.nixlore.dev>
In-Reply-To: <61518@nixpkgs.nixlore.dev>
References: <61518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61518/commits/003a31eec9dbb174e0a4e67876d5fc153fe7a1b4
X-GitHub-Login: herrwiese
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed for upcoming mitigations for newly disclosed flaws in
Intel processors.  Thanks, Intel.  Anyways, what do you actually do
for a living?

See also:

  CVE-2018-12126  MSBDS  Microarchitectural Store Buffer Data Sampling
  CVE-2018-12130  MFBDS  Microarchitectural Fill Buffer Data Sampling
  CVE-2018-12127  MLPDS  Microarchitectural Load Port Data Sampling
  CVE-2019-11091  MDSUM  Microarchitectural Data Sampling Uncacheable Memory
---
 pkgs/os-specific/linux/microcode/intel.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/microcode/intel.nix b/pkgs/os-specific/linux/microcode/intel.nix
index 2af0e60b9c1a..080fc0d3d47a 100644
--- a/pkgs/os-specific/linux/microcode/intel.nix
+++ b/pkgs/os-specific/linux/microcode/intel.nix
@@ -2,13 +2,13 @@
 
 stdenv.mkDerivation rec {
   pname = "microcode-intel";
-  version = "20190312";
+  version = "20190514";
 
   src = fetchFromGitHub {
     owner = "intel";
     repo = "Intel-Linux-Processor-Microcode-Data-Files";
     rev = "microcode-${version}";
-    sha256 = "0n381dai2mv9indsbbr4nfbmp4y4qhshgflr095fyvq5a8acw94m";
+    sha256 = "1xdxkmsnic191g7kljmrdcvg8vlwiwcrcxy9fnhpqsbsp6mjylv7";
   };
 
   nativeBuildInputs = [ iucode-tool libarchive ];
