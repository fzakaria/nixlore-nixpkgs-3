From: "Luis Pedro Coelho" <luis@luispedro.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] init bwa at 0.7.15
Date: Wed, 08 Jun 2016 09:07:37 +0000
Message-ID: <16064.patch.11de2b13d3e2@nixpkgs.nixlore.dev>
In-Reply-To: <16064@nixpkgs.nixlore.dev>
References: <16064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16064/commits/11de2b13d3e272d30ab712af68f5c49da33849ce
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../science/biology/bwa/default.nix           | 24 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 26 insertions(+)
 create mode 100644 pkgs/applications/science/biology/bwa/default.nix

diff --git a/pkgs/applications/science/biology/bwa/default.nix b/pkgs/applications/science/biology/bwa/default.nix
new file mode 100644
index 000000000000..e1a856926c6e
--- /dev/null
+++ b/pkgs/applications/science/biology/bwa/default.nix
@@ -0,0 +1,24 @@
+{ stdenv, fetchurl, zlib }:
+
+stdenv.mkDerivation rec {
+  name = "bwa-${version}";
+  version = "0.7.15";
+
+  src = fetchurl {
+    url = "https://github.com/lh3/bwa/releases/download/v0.7.15/bwa-0.7.15.tar.bz2";
+    sha256 = "0585ikg0gv0mpyw9iq0bq9n0hr95867bbv8jbzs9pk4slkpsymig";
+  };
+
+  buildInputs = [ zlib ];
+  installPhase = ''
+    mkdir -p $out/bin
+    cp bwa $out/bin
+    '';
+
+  meta = with stdenv.lib; {
+    description = "A software package for mapping low-divergent sequences against a large reference genome, such as the human genome";
+    license = licenses.gpl3;
+    homepage = http://bio-bwa.sourceforge.net/;
+    maintainers = with maintainers; [ luispedro ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 83f5c2779fbc..190739459498 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -15942,6 +15942,8 @@ in
 
   samtools = callPackage ../applications/science/biology/samtools/default.nix { };
 
+  bwa = callPackage ../applications/science/biology/bwa/default.nix { };
+
 
   ### SCIENCE/MATH
 
