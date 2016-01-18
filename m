From: "Slawomir Gonet" <slawek@otwiera.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pioneer: nixpkg added
Date: Mon, 18 Jan 2016 18:04:32 +0000
Message-ID: <12454.patch.2ad985f3edcd@nixpkgs.nixlore.dev>
In-Reply-To: <12454@nixpkgs.nixlore.dev>
References: <12454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12454/commits/2ad985f3edcd181dac7a083939100d08c1e70d04
X-GitHub-Login: otwieracz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/pioneer/default.nix  | 42 +++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 44 insertions(+)
 create mode 100644 pkgs/games/pioneer/default.nix

diff --git a/pkgs/games/pioneer/default.nix b/pkgs/games/pioneer/default.nix
new file mode 100644
index 000000000000..fc5bfbb4b705
--- /dev/null
+++ b/pkgs/games/pioneer/default.nix
@@ -0,0 +1,42 @@
+{ fetchFromGitHub, stdenv, automake, curl, libsigcxx, SDL2
+, SDL2_image, freetype, libvorbis, libpng, assimp, mesa
+, autoconf, pkgconfig }:
+
+let
+  version = "20160116";
+  checksum = "07w5yin2xhb0fdlj1aipi64yx6vnr1siahsy0bxvzi06d73ffj6r";
+in
+stdenv.mkDerivation rec {
+  name = "pioneer-${version}";
+
+  src = fetchFromGitHub{
+    owner = "pioneerspacesim";
+    repo = "pioneer";
+    rev = version;
+    sha256 = checksum;
+  };
+
+  buildInputs = [
+    automake curl libsigcxx SDL2 SDL2_image freetype libvorbis
+    libpng assimp mesa autoconf pkgconfig
+  ];
+
+  NIX_CFLAGS_COMPILE = [
+    "-I${SDL2}/include/SDL2"
+  ];
+
+
+  preConfigure = ''
+     export PIONEER_DATA_DIR="$out/share/pioneer/data";
+    ./bootstrap
+  '';
+
+  meta = with stdenv.lib; {
+    description = "Pioneer is a space adventure game set in the Milky Way galaxy at the turn of the 31st century.";
+    homepage = "http://pioneerspacesim.net";
+    license = with licenses; [
+        gpl3 cc-by-sa-30
+    ];
+    platforms = [ "x86_64-linux" "i686-linux" ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index db389d42c351..7b24a4978f52 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -14220,6 +14220,8 @@ let
 
   pingus = callPackage ../games/pingus {};
 
+  pioneer = callPackage ../games/pioneer { };
+
   pioneers = callPackage ../games/pioneers { };
 
   planetary_annihilation = callPackage ../games/planetaryannihilation { };
