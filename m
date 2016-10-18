From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/13] pythia: init at 8.219
Date: Tue, 18 Oct 2016 22:58:36 +0000
Message-ID: <19666.patch.6aa5dc11f168@nixpkgs.nixlore.dev>
In-Reply-To: <19666@nixpkgs.nixlore.dev>
References: <19666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19666/commits/6aa5dc11f168a7d30bfe7b94cc0c23990f6ccc7f
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/physics/pythia/default.nix      | 31 +++++++++++++++++++
 pkgs/top-level/all-packages.nix               |  2 ++
 2 files changed, 33 insertions(+)
 create mode 100644 pkgs/development/libraries/physics/pythia/default.nix

diff --git a/pkgs/development/libraries/physics/pythia/default.nix b/pkgs/development/libraries/physics/pythia/default.nix
new file mode 100644
index 000000000000..5a422a1c7c15
--- /dev/null
+++ b/pkgs/development/libraries/physics/pythia/default.nix
@@ -0,0 +1,31 @@
+{ stdenv, fetchurl, boost, fastjet, hepmc, lhapdf, rsync, zlib }:
+
+stdenv.mkDerivation rec {
+  name = "pythia-${version}";
+  version = "8.219";
+
+  src = fetchurl {
+    url = "http://home.thep.lu.se/~torbjorn/pythia8/pythia${builtins.replaceStrings ["."] [""] version}.tgz";
+    sha256 = "13fhphddl0jir8jyjvj6a9qz14wiv02q9lby8mcdyv8gsw0ir8hy";
+  };
+
+  buildInputs = [ boost fastjet hepmc zlib rsync lhapdf ];
+
+  preConfigure = ''
+    patchShebangs ./configure
+  '';
+
+  configureFlags = [
+    "--enable-shared"
+    "--with-hepmc2=${hepmc}"
+  ];
+
+  enableParallelBuilding = true;
+
+  meta = {
+    description = "A program for the generation of high-energy physics events";
+    license     = stdenv.lib.licenses.gpl2;
+    homepage    = http://home.thep.lu.se/~torbjorn/Pythia.html;
+    platforms   = stdenv.lib.platforms.unix;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 7276ea05dcf4..ff7778bf0ac4 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -16723,6 +16723,8 @@ in
 
   lhapdf = callPackage ../development/libraries/physics/lhapdf { };
 
+  pythia = callPackage ../development/libraries/physics/pythia { };
+
   rivet = callPackage ../development/libraries/physics/rivet { };
 
   thepeg = callPackage ../development/libraries/physics/thepeg { };
