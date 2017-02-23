From: "Eric Coissac" <eric.coissac@metabarcoding.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 9/9] No more tab in the nix file
Date: Thu, 23 Feb 2017 15:28:06 +0000
Message-ID: <23111.patch.b691dbec2bb1@nixpkgs.nixlore.dev>
In-Reply-To: <23111@nixpkgs.nixlore.dev>
References: <23111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23111/commits/b691dbec2bb146ed1c393f840ac80660cb672947
X-GitHub-Login: coissac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/biology/diamond/default.nix       | 74 +++++++++----------
 1 file changed, 37 insertions(+), 37 deletions(-)

diff --git a/pkgs/applications/science/biology/diamond/default.nix b/pkgs/applications/science/biology/diamond/default.nix
index 417f65afef37..cac53bd135c0 100644
--- a/pkgs/applications/science/biology/diamond/default.nix
+++ b/pkgs/applications/science/biology/diamond/default.nix
@@ -1,41 +1,41 @@
 { stdenv, fetchurl, cmake, gcc, zlib }:
 
 stdenv.mkDerivation rec {
-	  name = "diamond-0.8.36";
-	
-	  src = fetchurl {
-	    url = "https://github.com/bbuchfink/diamond/archive/v0.8.36.tar.gz";
-	    sha256 = "092smzzjcg51n3x4h84k52ijpz9m40ri838j9k2i463ribc3c8rh";
-	    };
-	
-	  patches = [
-	  		      ./diamond-0.8.36-no-warning.patch
-	  	   	    ];
-	  		
-	  nativeBuildInputs = [ cmake ];
-	  buildInputs = [ zlib ];
-	  	 
-	  meta = with stdenv.lib; {
-		    description = "Accelerated BLAST compatible local sequence aligner";
-		    longDescription = ''
-			    A sequence aligner for protein and translated DNA 
-			    searches and functions as a drop-in replacement for the NCBI BLAST 
-			    software tools. It is suitable for protein-protein search as well as 
-			    DNA-protein search on short reads and longer sequences including contigs 
-			    and assemblies, providing a speedup of BLAST ranging up to x20,000.
-			    
-			    DIAMOND is developed by Benjamin Buchfink. Feel free to contact him for support (Email Twitter).
-			
-					If you use DIAMOND in published research, please cite 
-					B. Buchfink, Xie C., D. Huson, 
-					"Fast and sensitive protein alignment using DIAMOND", 
-					Nature Methods 12, 59-60 (2015).
-		      '';
-		    homepage = https://github.com/bbuchfink/diamond;
-		    license = {
-		    			fullName = "University of Tuebingen, Benjamin Buchfink";
-		    			url = https://raw.githubusercontent.com/bbuchfink/diamond/master/src/COPYING;
-		  			  };
-		    maintainers = [ maintainers.metabar ];
-  		};
+      name = "diamond-0.8.36";
+    
+      src = fetchurl {
+        url = "https://github.com/bbuchfink/diamond/archive/v0.8.36.tar.gz";
+        sha256 = "092smzzjcg51n3x4h84k52ijpz9m40ri838j9k2i463ribc3c8rh";
+        };
+    
+      patches = [
+                    ./diamond-0.8.36-no-warning.patch
+                     ];
+              
+      nativeBuildInputs = [ cmake ];
+      buildInputs = [ zlib ];
+           
+      meta = with stdenv.lib; {
+            description = "Accelerated BLAST compatible local sequence aligner";
+            longDescription = ''
+                A sequence aligner for protein and translated DNA 
+                searches and functions as a drop-in replacement for the NCBI BLAST 
+                software tools. It is suitable for protein-protein search as well as 
+                DNA-protein search on short reads and longer sequences including contigs 
+                and assemblies, providing a speedup of BLAST ranging up to x20,000.
+                
+                DIAMOND is developed by Benjamin Buchfink. Feel free to contact him for support (Email Twitter).
+            
+                    If you use DIAMOND in published research, please cite 
+                    B. Buchfink, Xie C., D. Huson, 
+                    "Fast and sensitive protein alignment using DIAMOND", 
+                    Nature Methods 12, 59-60 (2015).
+              '';
+            homepage = https://github.com/bbuchfink/diamond;
+            license = {
+                        fullName = "University of Tuebingen, Benjamin Buchfink";
+                        url = https://raw.githubusercontent.com/bbuchfink/diamond/master/src/COPYING;
+                        };
+            maintainers = [ maintainers.metabar ];
+          };
 }
