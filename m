From: "Bignaux Ronan" <ronan@aimao.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] fix typo
Date: Fri, 24 Aug 2018 12:33:09 +0000
Message-ID: <45580.patch.260bb072119b@nixpkgs.nixlore.dev>
In-Reply-To: <45580@nixpkgs.nixlore.dev>
References: <45580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45580/commits/260bb072119b55ec91e38c92867be72d8ce2e688
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mbrola/default.nix | 114 +++++++++++-----------
 1 file changed, 57 insertions(+), 57 deletions(-)

diff --git a/pkgs/applications/misc/mbrola/default.nix b/pkgs/applications/misc/mbrola/default.nix
index a29cbc9a1085..d4aa99bf2ba8 100644
--- a/pkgs/applications/misc/mbrola/default.nix
+++ b/pkgs/applications/misc/mbrola/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchurl, unzip, bash, patchelf, stdenv_32bit, makeWrapper, gcc_multi }:
 
 let
-	TCTS="https://tcts.fpms.ac.be/synthesis/mbrola";
+	TCTS = "https://tcts.fpms.ac.be/synthesis/mbrola";
 
 	# debian provides manpage and libstrongexit.so
 	# read https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=856331;msg=5
@@ -11,20 +11,20 @@ let
 	};
 
 	binaries = rec {
-	      i686-linux = fetchurl  {
-		    url = "${TCTS}/bin/pclinux/mbr301h.zip";
-		    sha256 = "0vlxb2jpvps4nbgm9dfglik0973bf4fpr0v8rrpj08y8jynjyh6z";
-	      };
-	      x86_64-linux = i686-linux; # mbrola_AMD_Linux.zip is outofdate, we have to use 32bits
-	      powerpc-linux = i686-linux;
-    };
-
-    voicefr1 = fetchurl {
+		i686-linux = fetchurl  {
+			url = "${TCTS}/bin/pclinux/mbr301h.zip";
+			sha256 = "0vlxb2jpvps4nbgm9dfglik0973bf4fpr0v8rrpj08y8jynjyh6z";
+		};
+		x86_64-linux = i686-linux; # mbrola_AMD_Linux.zip is broken, we have to use 32bits
+		powerpc-linux = i686-linux;
+	};
+
+	voicefr1 = fetchurl {
 		url = "${TCTS}/dba/fr1/fr1-990204.zip";
 		sha256 = "0c9qza71l6in4c6rgl5pqhy7x4as9fcfyb6sxqy3rxaf547w7d4f";
 	};
 
-    voicefr2 = fetchurl {
+	voicefr2 = fetchurl {
 		url = "${TCTS}/dba/fr2/fr2-980806.zip";
 		sha256 = "01qk4wq20gap1inj43igy1llg3rq685vdgrvsflhvl3fcxhn70rv";
 	};
@@ -32,51 +32,51 @@ in
 
 stdenv.mkDerivation rec {
 
-	pname = "mbrola";
-	name = "${pname}-${version}";
-	version = "3.0.1h";
-	
-	src = deb;
-	binary = binaries."${stdenv.system}" or (throw "unsupported system: ${stdenv.system}");
-
-	buildInputs = [ unzip ];
-	nativeBuildInputs = [ patchelf makeWrapper gcc_multi ];
-	
-	postUnpack = ''
-
-		pushd $sourceRoot
-		unzip ${binary}
-		unzip ${voicefr1} 
-		unzip ${voicefr2}
-		popd
-	'';
+pname = "mbrola";
+name = "${pname}-${version}";
+version = "3.0.1h";
 
-	buildPhase = ''
-		case "${stdenv.system}" in
-			i686*)
-				cp mbrola-linux-i386 mbrola
-				;;
-			x86_64*)
-				cp mbrola-linux-i386 mbrola
-				gcc -m32 strongexit/strongexit.c -o libstrongexit.so -shared -fPIC
-				patchelf --set-interpreter                            \
-			        ${stdenv_32bit.cc.libc.out}/lib/32/ld-linux.so.2  \
-			        mbrola
-				;;
-			powerpc*)
-				cp mbrola302b-linux-ppc mbrola
-				;;
-			sparc)
-				cp mbrola-SuSElinux-ultra1.dat mbrola
-				;;
-			alpha)
-				cp mbrola-linux-alpha mbrola
-				;;
-			*)
-				echo "mbrola binary not available on this architecture."
-				exit 1
-		esac
-	'';
+src = deb;
+binary = binaries."${stdenv.system}" or (throw "unsupported system: ${stdenv.system}");
+
+buildInputs = [ unzip ];
+nativeBuildInputs = [ patchelf makeWrapper gcc_multi ];
+
+postUnpack = ''
+
+	pushd $sourceRoot
+	unzip ${binary}
+	unzip ${voicefr1}
+	unzip ${voicefr2}
+	popd
+'';
+
+buildPhase = ''
+	case "${stdenv.system}" in
+		i686*)
+			cp mbrola-linux-i386 mbrola
+			;;
+		x86_64*)
+			cp mbrola-linux-i386 mbrola
+			gcc -m32 strongexit/strongexit.c -o libstrongexit.so -shared -fPIC
+			patchelf --set-interpreter                            \
+			${stdenv_32bit.cc.libc.out}/lib/32/ld-linux.so.2  \
+			mbrola
+		;;
+		powerpc*)
+			cp mbrola302b-linux-ppc mbrola
+		;;
+		sparc)
+			cp mbrola-SuSElinux-ultra1.dat mbrola
+		;;
+		alpha)
+			cp mbrola-linux-alpha mbrola
+		;;
+		*)
+			echo "mbrola binary not available on this architecture."
+			exit 1
+	esac
+'';
 
 	installPhase = ''
 		mkdir -p $out/{bin,share/mbrola/voices}
@@ -88,10 +88,10 @@ stdenv.mkDerivation rec {
 		mkdir -p $out/lib/
 		cp libstrongexit.so $out/lib/
 		wrapProgram $out/bin/mbrola \
-			--prefix LD_PRELOAD : "$out/lib/libstrongexit.so"
+		--prefix LD_PRELOAD : "$out/lib/libstrongexit.so"
 
 		for voice in ??[0-9]; do
-			cp -a $voice $out/share/mbrola/voices
+		cp -a $voice $out/share/mbrola/voices
 		done
 	'';
 
