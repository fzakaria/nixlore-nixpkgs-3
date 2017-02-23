From: "Eric Coissac" <eric.coissac@metabarcoding.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] New version of the diamond 0.8.36 package
Date: Thu, 23 Feb 2017 15:27:59 +0000
Message-ID: <23111.patch.ef25aa8c0613@nixpkgs.nixlore.dev>
In-Reply-To: <23111@nixpkgs.nixlore.dev>
References: <23111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23111/commits/ef25aa8c0613199c3d2b8084fb73bb5188801c5d
X-GitHub-Login: coissac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/biology/diamond/default.nix       | 44 +++++++++++++++++++
 .../diamond/diamond-0.8.36-no-warning.patch   | 20 +++++++++
 pkgs/top-level/all-packages.nix               |  2 +
 3 files changed, 66 insertions(+)
 create mode 100644 pkgs/applications/science/biology/diamond/default.nix
 create mode 100644 pkgs/applications/science/biology/diamond/diamond-0.8.36-no-warning.patch

diff --git a/pkgs/applications/science/biology/diamond/default.nix b/pkgs/applications/science/biology/diamond/default.nix
new file mode 100644
index 000000000000..12afe1577ac2
--- /dev/null
+++ b/pkgs/applications/science/biology/diamond/default.nix
@@ -0,0 +1,44 @@
+{ stdenv, fetchurl, cmake, gcc, zlib }:
+
+stdenv.mkDerivation rec {
+	  name = "diamond-0.8.36";
+	
+	  src = fetchurl {
+	    url = "https://github.com/bbuchfink/diamond/archive/v0.8.36.tar.gz";
+	    sha256 = "092smzzjcg51n3x4h84k52ijpz9m40ri838j9k2i463ribc3c8rh";
+	    };
+	
+	  patches = [
+	  		      ./diamond-0.8.36-no-warning.patch
+	  	   	    ];
+	  		
+	  nativeBuildInputs = [ cmake ];
+	  buildInputs = [ zlib ];
+	  	 
+	  meta = with stdenv.lib; {
+		    description = "Accelerated BLAST compatible local sequence aligner";
+		    longDescription = ''
+			    A sequence aligner for protein and translated DNA 
+			    searches and functions as a drop-in replacement for the NCBI BLAST 
+			    software tools. It is suitable for protein-protein search as well as 
+			    DNA-protein search on short reads and longer sequences including contigs 
+			    and assemblies, providing a speedup of BLAST ranging up to x20,000.
+			    
+			    DIAMOND is developed by Benjamin Buchfink. Feel free to contact him for support (Email Twitter).
+			
+					If you use DIAMOND in published research, please cite 
+					B. Buchfink, Xie C., D. Huson, 
+					"Fast and sensitive protein alignment using DIAMOND", 
+					Nature Methods 12, 59-60 (2015).
+		      '';
+		    homepage = https://github.com/bbuchfink/diamond;
+		    license = {
+		    			fullName = "University of Tuebingen, Benjamin Buchfink";
+		    			url = https://raw.githubusercontent.com/bbuchfink/diamond/master/src/COPYING;
+		  			  };
+		    maintainers = [ maintainers.metabar ];
+  		};
+}
+
+
+
diff --git a/pkgs/applications/science/biology/diamond/diamond-0.8.36-no-warning.patch b/pkgs/applications/science/biology/diamond/diamond-0.8.36-no-warning.patch
new file mode 100644
index 000000000000..a16d475c5564
--- /dev/null
+++ b/pkgs/applications/science/biology/diamond/diamond-0.8.36-no-warning.patch
@@ -0,0 +1,20 @@
+diff -u -r diamond-0.8.36/src/dp/scalar_traceback.h diamond-0.8.36-patched/src/dp/scalar_traceback.h
+--- diamond-0.8.36/src/dp/scalar_traceback.h	2017-02-06 16:32:05.000000000 +0100
++++ diamond-0.8.36-patched/src/dp/scalar_traceback.h	2017-02-23 15:13:24.000000000 +0100
+@@ -19,6 +19,7 @@
+ #ifndef SCALAR_TRACEBACK_H_
+ #define SCALAR_TRACEBACK_H_
+ 
++#include <cmath>
+ #include <exception>
+ #include "../basic/score_matrix.h"
+ 
+@@ -31,7 +32,7 @@
+ template<>
+ inline bool almost_equal<float>(float x, float y)
+ {
+-	return abs(x - y) < 0.001f;
++	return std::abs(x - y) < 0.001f;
+ }
+ 
+ template<typename _score>
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 29caabbda57f..0527cc7d14a8 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -17186,6 +17186,8 @@ with pkgs;
 
   bcftools = callPackage ../applications/science/biology/bcftools { };
 
+  diamond = callPackage ../applications/science/biology/diamond { };
+
   ecopcr = callPackage ../applications/science/biology/ecopcr { };
 
   emboss = callPackage ../applications/science/biology/emboss { };
