From: "Chris Rendle-Short" <chris@killred.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] infra-arcana: init at unstable-2019-04-22
Date: Sun, 12 May 2019 11:07:03 +0000
Message-ID: <61360.patch.9b7532a79bdb@nixpkgs.nixlore.dev>
In-Reply-To: <61360@nixpkgs.nixlore.dev>
References: <61360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61360/commits/9b7532a79bdb85a29c910bc4a744bf3bf7f41484
X-GitHub-Login: lightbulbjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Small tweaks applied:
  - PNG XDG icons extracted from the provided ICO icon.
  - XDG .desktop file generated.

Note that this application doesn't follow FHS layout.
---
 pkgs/games/infra-arcana/default.nix | 75 +++++++++++++++++++++++++++++
 pkgs/top-level/all-packages.nix     |  2 +
 2 files changed, 77 insertions(+)
 create mode 100644 pkgs/games/infra-arcana/default.nix

diff --git a/pkgs/games/infra-arcana/default.nix b/pkgs/games/infra-arcana/default.nix
new file mode 100644
index 000000000000..341c72fa911e
--- /dev/null
+++ b/pkgs/games/infra-arcana/default.nix
@@ -0,0 +1,75 @@
+{ stdenv, fetchFromGitLab, cmake, makeWrapper, makeDesktopItem, graphicsmagick,
+  SDL2, SDL2_image, SDL2_mixer }:
+
+stdenv.mkDerivation rec {
+  name = "infra-arcana-${version}";
+  version = "unstable-2019-04-22";
+
+  src = fetchFromGitLab {
+    owner = "martin-tornqvist";
+    repo = "ia";
+    rev = "38f192f1d5b3d20739074c35b5b2a70d997ea3a0";
+    sha256 = "0qgcvcpwv5mpiiq0p2881282pk3k10cmhnidbwrrsa2h9mrr2d5y";
+  };
+
+  nativeBuildInputs = [ cmake makeWrapper graphicsmagick ];
+
+  buildInputs = [ SDL2 SDL2_image SDL2_mixer ];
+
+  NIX_CFLAGS_COMPILE="-Wno-error=unused-value";
+
+  desktopItem = makeDesktopItem {
+    name = "infra-arcana";
+    desktopName = "Infra Arcana";
+    genericName = "Infra Arcana";
+    comment = meta.description;
+    icon = "infra-arcana";
+    exec = "infra-arcana";
+    categories = "Game;AdventureGame;";
+    extraEntries = ''
+      StartupWMClass=.ia-wrapped
+    '';
+  };
+
+  postPatch = ''
+    # Set release date
+    substituteInPlace src/version.cpp --replace __DATE__ "\"Apr 22 2019\""
+  '';
+
+  postInstall = ''
+    mkdir $out/opt $out/bin
+    cp -r target/ia $out/opt
+    wrapProgram $out/opt/ia/ia --run "cd $out/opt/ia"
+    ln -s $out/opt/ia/ia $out/bin/infra-arcana
+
+    # Set release version
+    echo ${builtins.substring 0 8 src.rev} > $out/opt/ia/data/git-sha1.txt
+
+    # Extract PNG icons from included ICO file
+    i=0; for s in 16 32 48 64 128 256; do
+      iconPath=$out/share/icons/hicolor/$s"x"$s/apps
+      mkdir -p $iconPath
+      gm convert -transparent white ../icon/icon.ico\[$i\] \
+        $iconPath/infra-arcana.png
+      i=$((i+1))
+    done
+
+    install -m 444 -D ${desktopItem}/share/applications/infra-arcana.desktop \
+      $out/share/applications/infra-arcana.desktop
+  '';
+
+  meta = with stdenv.lib; {
+    description = "A Roguelike set in the early 20th century";
+    homepage = "https://gitlab.com/martin-tornqvist/ia/";
+    longDescription = ''
+      Infra Arcana is a Roguelike set in the early 20th century. The goal is
+      to explore the lair of a dreaded cult called The Church of Starry Wisdom.
+      Buried deep beneath their hallowed grounds lies an artifact called The
+      Shining Trapezohedron - a window to all secrets of the universe. Your
+      ultimate goal is to unearth this artifact.
+    '';
+    platforms = platforms.linux;
+    license = licenses.agpl3Plus;
+    maintainers = [ maintainers.lightbulbjim ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2bca04615183..fd1be9bcd766 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -21368,6 +21368,8 @@ in
 
   icbm3d = callPackage ../games/icbm3d { };
 
+  infra-arcana = callPackage ../games/infra-arcana { };
+
   ingen = callPackage ../applications/audio/ingen {
     inherit (pythonPackages) rdflib;
   };
