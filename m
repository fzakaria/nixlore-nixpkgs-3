From: "Manuel Reinhardt" <reinhardt@syslab.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nudoku: init at 1.0.0
Date: Mon, 22 Jul 2019 07:43:29 +0000
Message-ID: <65251.patch.9f163853a413@nixpkgs.nixlore.dev>
In-Reply-To: <65251@nixpkgs.nixlore.dev>
References: <65251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65251/commits/9f163853a413205fe2d20e44e16c9a7254bf618b
X-GitHub-Login: reinhardt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/nudoku/default.nix   | 32 ++++++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix |  2 ++
 2 files changed, 34 insertions(+)
 create mode 100644 pkgs/games/nudoku/default.nix

diff --git a/pkgs/games/nudoku/default.nix b/pkgs/games/nudoku/default.nix
new file mode 100644
index 000000000000..325318336002
--- /dev/null
+++ b/pkgs/games/nudoku/default.nix
@@ -0,0 +1,32 @@
+{stdenv, fetchurl, ncurses}:
+let
+  s = 
+  rec {
+    baseName = "nudoku";
+    version = "1.0.0";
+    name = "${baseName}-${version}";
+    url = "https://github.com/jubalh/nudoku/releases/download/${version}/${baseName}-${version}.tar.xz";
+    sha256 = "0nr2j2z07nxk70s8xnmmpzccxicf7kn5mbwby2kg6aq8paarjm8k";
+  };
+  buildInputs = [
+    ncurses
+  ];
+in
+stdenv.mkDerivation {
+  inherit (s) name version;
+  inherit buildInputs;
+  src = fetchurl {
+    inherit (s) url sha256;
+  };
+  preInstall = ''
+    mkdir -p {share/man,bin}
+  '';
+  meta = {
+    inherit (s) version;
+    description = ''A ncurses based sudoku game'';
+    license = stdenv.lib.licenses.gpl3;
+    maintainers = [ "Manuel Reinhardt <manuel.reinhardt@neon-cathedral.net>" ];
+    platforms = stdenv.lib.platforms.linux;
+    homepage = https://github.com/jubalh/nudoku;
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 1b55b99f2ab1..71a3252b414f 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21832,6 +21832,8 @@ in
 
   newtonwars = callPackage ../games/newtonwars { };
 
+  nudoku = callPackage ../games/nudoku { };
+
   nxengine-evo = callPackage ../games/nxengine-evo { };
 
   odamex = callPackage ../games/odamex { };
