From: =?utf-8?q?Guillaume_Mass=C3=A9?= <masgui@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kawkab-mono font type
Date: Thu, 15 Oct 2015 20:58:36 +0000
Message-ID: <10405.patch.ca9b59a3edc4@nixpkgs.nixlore.dev>
In-Reply-To: <10405@nixpkgs.nixlore.dev>
References: <10405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10405/commits/ca9b59a3edc48dabca8caedc5467884b8142690c
X-GitHub-Login: MasseGuillaume
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/kawkab-mono/default.nix | 26 +++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix         |  2 ++
 2 files changed, 28 insertions(+)
 create mode 100644 pkgs/data/fonts/kawkab-mono/default.nix

diff --git a/pkgs/data/fonts/kawkab-mono/default.nix b/pkgs/data/fonts/kawkab-mono/default.nix
new file mode 100644
index 000000000000..4f6e430f7a24
--- /dev/null
+++ b/pkgs/data/fonts/kawkab-mono/default.nix
@@ -0,0 +1,26 @@
+{stdenv, fetchurl, unzip}:
+
+stdenv.mkDerivation rec {
+  name = "kawkab-mono-20151015";
+
+  src = fetchurl {
+    url = "http://makkuk.com/kawkab-mono/downloads/kawkab-mono-0.1.zip";
+    sha256 = "16pv9s4q7199aacbzfi2d10rcrq77vyfvzcy42g80nhfrkz1cb0m";
+  };
+
+  buildInputs = [ unzip ];
+  sourceRoot = ".";
+
+  installPhase = ''
+    mkdir -p $out/share/fonts/truetype
+    cp *.ttf $out/share/fonts/truetype
+  '';
+
+  meta = {
+    description = "An arab fixed-width font";
+    homepage = "http://makkuk.com/kawkab-mono/";
+    license = stdenv.lib.licenses.ofl;
+  };
+}
+
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index b1608bf2f2e5..cd5462b15b09 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -10537,6 +10537,8 @@ let
 
   junicode = callPackage ../data/fonts/junicode { };
 
+  kawkab-mono-font = callPackage ../data/fonts/kawkab-mono {};
+
   kochi-substitute = callPackage ../data/fonts/kochi-substitute {};
 
   kochi-substitute-naga10 = callPackage ../data/fonts/kochi-substitute-naga10 {};
