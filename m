From: "Matthias Beyer" <mail@beyermatthias.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ag: init at 0.30.0
Date: Sun, 12 Jul 2015 19:09:45 +0000
Message-ID: <8785.patch.22b305a30884@nixpkgs.nixlore.dev>
In-Reply-To: <8785@nixpkgs.nixlore.dev>
References: <8785@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8785/commits/22b305a308844a884fddeb02e40da21571c33f62
X-GitHub-Login: matthiasbeyer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/ag/default.nix  | 35 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 37 insertions(+)
 create mode 100644 pkgs/tools/misc/ag/default.nix

diff --git a/pkgs/tools/misc/ag/default.nix b/pkgs/tools/misc/ag/default.nix
new file mode 100644
index 000000000000..b0623d5b2e80
--- /dev/null
+++ b/pkgs/tools/misc/ag/default.nix
@@ -0,0 +1,35 @@
+{ stdenv, fetchurl, pkgs }:
+
+stdenv.mkDerivation rec {
+  version = "0.30.0";
+  name = "ag-${version}";
+
+  src = fetchurl {
+    url = "https://github.com/ggreer/the_silver_searcher/archive/${version}.tar.gz";
+    sha256 = "1nx5glgd0x55z073qcaazav5sm0jfvxai2bykkldniv6z601pdm3";
+  };
+
+  buildInputs = with pkgs; [ autoconf automake pkgconfig gnugrep.pcre lzma ];
+
+  configurePhase = ''
+    sed -i 's,:/usr/local/bin/,,' build.sh
+    ./build.sh PREFIX=$out
+  '';
+
+  buildPhase = ''
+    make PREFIX=$out
+  '';
+
+  installPhase = ''
+    make PREFIX=$out prefix=$out install
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A code-searching tool similar to ack, but faster";
+    homepage = "http://geoff.greer.fm/ag/";
+    license = license.asl20;
+    platforms = platforms.linux; # can only test on linux
+    maintainers = [ maintainers.matthiasbeyer ];
+  };
+}
+
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 18c5f535b79d..4bf380910876 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -5831,6 +5831,8 @@ let
 
   afflib = callPackage ../development/libraries/afflib { };
 
+  ag = callPackage ../tools/misc/ag { };
+
   agg = callPackage ../development/libraries/agg { };
 
   allegro = callPackage ../development/libraries/allegro {};
