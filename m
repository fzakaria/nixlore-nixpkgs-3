From: "leo60228" <iakornfeld@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gamemode: init at 1.4
Date: Fri, 30 Aug 2019 16:51:47 +0000
Message-ID: <67779.patch.5c92aa620096@nixpkgs.nixlore.dev>
In-Reply-To: <67779@nixpkgs.nixlore.dev>
References: <67779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67779/commits/5c92aa6200967c7c0ad5615d9f5876fc77d91818
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/gamemode/default.nix       | 30 +++++++++++++++++++++++++++
 pkgs/games/gamemode/gamemoderun.patch | 15 ++++++++++++++
 pkgs/top-level/all-packages.nix       |  2 ++
 3 files changed, 47 insertions(+)
 create mode 100644 pkgs/games/gamemode/default.nix
 create mode 100644 pkgs/games/gamemode/gamemoderun.patch

diff --git a/pkgs/games/gamemode/default.nix b/pkgs/games/gamemode/default.nix
new file mode 100644
index 000000000000..605a986238ff
--- /dev/null
+++ b/pkgs/games/gamemode/default.nix
@@ -0,0 +1,30 @@
+{ stdenv, meson, ninja, fetchFromGitHub, systemd, pkgconfig, dbus }:
+
+stdenv.mkDerivation rec {
+  pname = "gamemode";
+  version = "1.4";
+
+  nativeBuildInputs = [ meson ninja pkgconfig ];
+
+  buildInputs = [ systemd dbus ];
+
+  src = fetchFromGitHub {
+    owner = "FeralInteractive";
+    repo = "gamemode";
+    rev = "7ced21f4b30cc4ceb67928889bc57af8784f1009";
+    sha256 = "19s73yblbv8c7dw41sb713cjy1y6wr2srn9wvqdcsqgc159z4sj2";
+    fetchSubmodules = true;
+  };
+
+  mesonFlags = "-Dwith-systemd-user-unit-dir=share/systemd/user";
+
+  patches = [ ./gamemoderun.patch ];
+
+  meta = with stdenv.lib; {
+    description = "Optimise Linux system performance on demand";
+    homepage = https://github.com/FeralInteractive/GameMode/;
+    license = licenses.bsd3;
+    platforms = platforms.linux;
+    maintainers = [ maintainers.leo60228 ];
+  };
+}
diff --git a/pkgs/games/gamemode/gamemoderun.patch b/pkgs/games/gamemode/gamemoderun.patch
new file mode 100644
index 000000000000..2b376f1fff3a
--- /dev/null
+++ b/pkgs/games/gamemode/gamemoderun.patch
@@ -0,0 +1,15 @@
+diff --git a/data/gamemoderun.in b/data/gamemoderun.in
+index 659e33e..3c7399c 100755
+--- a/data/gamemoderun.in
++++ b/data/gamemoderun.in
+@@ -5,6 +5,9 @@
+ # appropriate path depending on whether the app is 32- or 64-bit.
+ GAMEMODEAUTO="@GAMEMODE_PREFIX@/\$LIB/libgamemodeauto.so.0"
+ 
++GAMEMODE="@GAMEMODE_PREFIX@/\$LIB/"
++
+ LD_PRELOAD="${GAMEMODEAUTO}${LD_PRELOAD:+:$LD_PRELOAD}"
++LD_LIBRARY_PATH="${GAMEMODE}${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
+ 
+-exec $GAMEMODERUNEXEC env LD_PRELOAD="${LD_PRELOAD}" "$@"
++exec $GAMEMODERUNEXEC env LD_PRELOAD="${LD_PRELOAD}" LD_LIBRARY_PATH="${LD_LIBRARY_PATH}" "$@"
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index deac1550c0d2..3b0d0b3e04b0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -22154,6 +22154,8 @@ in
 
   gambatte = callPackage ../games/gambatte { };
 
+  gamemode = callPackage ../games/gamemode { };
+
   garden-of-coloured-lights = callPackage ../games/garden-of-coloured-lights { allegro = allegro4; };
 
   gargoyle = callPackage ../games/gargoyle {
