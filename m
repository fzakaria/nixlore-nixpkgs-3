From: "Bignaux Ronan" <ronan@aimao.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] mbrola: init at 3.0.1h
Date: Fri, 24 Aug 2018 12:33:06 +0000
Message-ID: <45580.patch.1f1c7c882167@nixpkgs.nixlore.dev>
In-Reply-To: <45580@nixpkgs.nixlore.dev>
References: <45580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45580/commits/1f1c7c8821676ae7195aff68b52c351770a27910
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/mbrola/default.nix | 106 ++++++++++++++++++++++
 pkgs/top-level/all-packages.nix           |   2 +
 2 files changed, 108 insertions(+)
 create mode 100644 pkgs/applications/misc/mbrola/default.nix

diff --git a/pkgs/applications/misc/mbrola/default.nix b/pkgs/applications/misc/mbrola/default.nix
new file mode 100644
index 000000000000..d0994d7e676f
--- /dev/null
+++ b/pkgs/applications/misc/mbrola/default.nix
@@ -0,0 +1,106 @@
+{ stdenv, fetchurl, unzip, bash, patchelf, stdenv_32bit, makeWrapper, gcc_multi }:
+
+let
+	TCTS="https://tcts.fpms.ac.be/synthesis/mbrola";
+
+	# debian provides manpage and libstrongexit.so
+	# read https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=856331;msg=5
+	deb = fetchurl {
+		url = "http://http.debian.net/debian/pool/non-free/m/mbrola/mbrola_3.01h+2-3.debian.tar.xz";
+		sha256 = "16m99l5xscq20vishdk4y9svsmzfdw3f54ifjdhikgpsw2blbnq0";
+	};
+
+	binaries = rec {
+	      i686-linux = fetchurl  {
+		    url = "${TCTS}/bin/pclinux/mbr301h.zip";
+		    sha256 = "0vlxb2jpvps4nbgm9dfglik0973bf4fpr0v8rrpj08y8jynjyh6z";
+	      };
+	      x86_64-linux = i686-linux; # mbrola_AMD_Linux.zip is outofdate, we have to use 32bits
+	      powerpc-linux = i686-linux;
+    };
+
+    voicefr1 = fetchurl {
+		url = "${TCTS}/dba/fr1/fr1-990204.zip";
+		sha256 = "0c9qza71l6in4c6rgl5pqhy7x4as9fcfyb6sxqy3rxaf547w7d4f";
+	};
+
+    voicefr2 = fetchurl {
+		url = "${TCTS}/dba/fr2/fr2-980806.zip";
+		sha256 = "01qk4wq20gap1inj43igy1llg3rq685vdgrvsflhvl3fcxhn70rv";
+	};
+in
+
+stdenv.mkDerivation rec {
+
+	pname = "mbrola";
+	name = "${pname}-${version}";
+	version = "3.0.1h";
+	
+	src = deb;
+	binary = binaries."${stdenv.system}" or (throw "unsupported system: ${stdenv.system}");
+
+	buildInputs = [ unzip ];
+	nativeBuildInputs = [ patchelf makeWrapper gcc_multi ];
+	propagatedBuildInputs = [ bash ];
+	
+	postUnpack = ''
+
+		pushd $sourceRoot
+		unzip ${binary}
+		unzip ${voicefr1} 
+		unzip ${voicefr2}
+		popd
+	'';
+
+	buildPhase = ''
+		case "${stdenv.system}" in
+			i686*)
+				cp mbrola-linux-i386 mbrola
+				;;
+			x86_64*)
+				cp mbrola-linux-i386 mbrola
+				gcc -m32 strongexit/strongexit.c -o libstrongexit.so -shared -fPIC
+				patchelf --set-interpreter                            \
+			        ${stdenv_32bit.cc.libc.out}/lib/32/ld-linux.so.2  \
+			        mbrola
+				;;
+			powerpc*)
+				cp mbrola302b-linux-ppc mbrola
+				;;
+			sparc)
+				cp mbrola-SuSElinux-ultra1.dat mbrola
+				;;
+			alpha)
+				cp mbrola-linux-alpha mbrola
+				;;
+			*)
+				echo "mbrola binary not available on this architecture."
+				exit 1
+		esac
+	'';
+
+	installPhase = ''
+		mkdir -p $out/{bin,share/mbrola/voices}
+		cp mbrola $out/bin/mbrola
+
+		mkdir -p $out/share/man/man1
+		cp mbrola.1 $out/share/man/man1
+
+		mkdir -p $out/lib/
+		cp libstrongexit.so $out/lib/
+		wrapProgram $out/bin/mbrola \
+			--prefix LD_PRELOAD : "$out/lib/libstrongexit.so"
+
+		for voice in ??[0-9]; do
+			cp -a $voice $out/share/mbrola/voices
+		done
+	'';
+
+	meta = with stdenv.lib; {
+		homepage = https://tcts.fpms.ac.be/synthesis/mbrola.html;
+		description = "Speech synthesizer based on the concatenation of diphones";
+		license = licenses.unfree; #MBROLA
+		maintainers = [ maintainers.genesis ];
+		platforms = [ "x86_64-linux" ];
+	};
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 82c68a7bcb31..8bb0c312e22e 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8401,6 +8401,8 @@ with pkgs;
   maven = maven3;
   maven3 = callPackage ../development/tools/build-managers/apache-maven { };
 
+  mbrola = callPackage ../applications/misc/mbrola { };
+  
   go-md2man = callPackage ../development/tools/misc/md2man {};
 
   minify = callPackage ../development/web/minify { };
