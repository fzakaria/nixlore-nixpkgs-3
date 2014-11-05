From: "David Rusu" <davidrusu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Added Hasklig font
Date: Wed, 05 Nov 2014 19:16:47 +0000
Message-ID: <4847.patch.47d83882ff4b@nixpkgs.nixlore.dev>
In-Reply-To: <4847@nixpkgs.nixlore.dev>
References: <4847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4847/commits/47d83882ff4b443ec5b4eb2752a99d61b8bc17f1
X-GitHub-Login: davidrusu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 lib/maintainers.nix                 |  1 +
 pkgs/data/fonts/hasklig/default.nix | 29 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 ++
 3 files changed, 32 insertions(+)
 create mode 100644 pkgs/data/fonts/hasklig/default.nix

diff --git a/lib/maintainers.nix b/lib/maintainers.nix
index e3b3b05067f7..79ed6391d57c 100644
--- a/lib/maintainers.nix
+++ b/lib/maintainers.nix
@@ -46,6 +46,7 @@
   coroa = "Jonas Hörsch <jonas@chaoflow.net>";
   cstrahan = "Charles Strahan <charles.c.strahan@gmail.com>";
   DamienCassou = "Damien Cassou <damien.cassou@gmail.com>";
+  davidrusu = "David Rusu <davidrusu.me@gmail.com>";
   dbohdan = "Danyil Bohdan <danyil.bohdan@gmail.com>";
   DerGuteMoritz = "Moritz Heidkamp <moritz@twoticketsplease.de>";
   dmalikov = "Dmitry Malikov <malikov.d.y@gmail.com>";
diff --git a/pkgs/data/fonts/hasklig/default.nix b/pkgs/data/fonts/hasklig/default.nix
new file mode 100644
index 000000000000..7472457f246f
--- /dev/null
+++ b/pkgs/data/fonts/hasklig/default.nix
@@ -0,0 +1,29 @@
+{stdenv, fetchurl, unzip}:
+
+stdenv.mkDerivation {
+  name = "hasklig-0.4";
+  
+  src = fetchurl {
+    url = "https://github.com/i-tu/Hasklig/releases/download/0.4/Hasklig-0.4.zip";
+    sha256 = "14j0zfapw6s6x5psp1rvx2i59rxdwb1jgwfgfhzhypr22qy40xi8";
+  };
+  
+  buildInputs = [ unzip ];
+
+  sourceRoot = ".";
+  
+  phases = [ "unpackPhase" "installPhase"];
+
+  installPhase = ''
+    mkdir -p $out/share/fonts/opentype
+    cp *.otf $out/share/fonts/opentype
+  '';
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/i-tu/Hasklig";
+    description = "A font with ligatures for Haskell code based off Source Code Pro";
+    license = licenses.ofl;
+    platforms = platforms.all;
+    maintainers = with maintainers; [ davidrusu ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index f21567a381c3..5279128d0339 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -8757,6 +8757,8 @@ let
 
   r5rs = callPackage ../data/documentation/rnrs/r5rs.nix { };
 
+  hasklig = callPackage ../data/fonts/hasklig {};
+  
   source-code-pro = callPackage ../data/fonts/source-code-pro {};
 
   source-sans-pro = callPackage ../data/fonts/source-sans-pro { };
