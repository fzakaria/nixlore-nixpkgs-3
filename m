From: "Tim Steinbach" <tim@nequissimus.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/29] Remove pal2nal
Date: Fri, 04 Nov 2016 02:11:41 +0000
Message-ID: <20142.patch.6d11e8ed4ca0@nixpkgs.nixlore.dev>
In-Reply-To: <20142@nixpkgs.nixlore.dev>
References: <20142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20142/commits/6d11e8ed4ca0e501894438cba1241c18a93d7c3d
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No longer build/exists
---
 .../science/biology/pal2nal/default.nix       | 31 -------------------
 pkgs/top-level/all-packages.nix               |  2 --
 2 files changed, 33 deletions(-)
 delete mode 100644 pkgs/applications/science/biology/pal2nal/default.nix

diff --git a/pkgs/applications/science/biology/pal2nal/default.nix b/pkgs/applications/science/biology/pal2nal/default.nix
deleted file mode 100644
index 956f8b07e989..000000000000
--- a/pkgs/applications/science/biology/pal2nal/default.nix
+++ /dev/null
@@ -1,31 +0,0 @@
-{stdenv, fetchurl, perl, paml}:
-
-stdenv.mkDerivation {
-  name = "pal2nal-12";
-  src = fetchurl {
-    url = http://coot.embl.de/pal2nal/distribution/pal2nal.v12.tar.gz;
-    sha256 = "1qj9sq5skpa7vyccl9gxc5ls85jwiq8j6mr8wvacz4yhyg0afy04";
-  };
-
-  installPhase = ''
-    mkdir -p $out/bin
-
-    cp -v pal2nal.pl $out/bin 
-
-    mkdir -p $out/doc
-
-    cp -v README $out/doc
-  '';
-
-  meta = {
-    description     = "Program for aligning nucleotide sequences based on an aminoacid alignment";
-    longDescription = ''
-   PAL2NAL is a program that converts a multiple sequence alignment of proteins and the corresponding DNA (or mRNA) sequences into a codon alignment. The program automatically assigns the corresponding codon sequence even if the input DNA sequence has mismatches with the input protein sequence, or contains UTRs, polyA tails. It can also deal with frame shifts in the input alignment, which is suitable for the analysis of pseudogenes. The resulting codon alignment can further be subjected to the calculation of synonymous (KS) and non-synonymous (KA) substitution rates.
-
-If the input is a pair of sequences, PAL2NAL automatically calculates KS and KA by the codeml program in PAML.
-'';
-    license        = "non-commercial";
-    homepage       = http://coot.embl.de/pal2nal/;
-    pkgMaintainer  = "Pjotr Prins";
-  };
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 8b7a1afbea57..60066d719641 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16340,8 +16340,6 @@ in
 
   paml = callPackage ../applications/science/biology/paml { };
 
-  pal2nal = callPackage ../applications/science/biology/pal2nal { };
-
   plink = callPackage ../applications/science/biology/plink/default.nix { };
 
   samtools = callPackage ../applications/science/biology/samtools/default.nix { };
