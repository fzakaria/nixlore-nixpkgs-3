From: "Kolby Crouch" <kjc.devel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] retroarch: mark broken libretro cores and fix snes9x core
Date: Mon, 14 Oct 2019 09:01:19 +0000
Message-ID: <71108.patch.e7a77b9e46da@nixpkgs.nixlore.dev>
In-Reply-To: <71108@nixpkgs.nixlore.dev>
References: <71108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71108/commits/e7a77b9e46da54a233f88dc14df3ac83fff738e0
X-GitHub-Login: kolbycrouch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/retroarch/cores.nix | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/pkgs/misc/emulators/retroarch/cores.nix b/pkgs/misc/emulators/retroarch/cores.nix
index dcea861c0f62..7934e9d07c9a 100644
--- a/pkgs/misc/emulators/retroarch/cores.nix
+++ b/pkgs/misc/emulators/retroarch/cores.nix
@@ -77,6 +77,7 @@ in with stdenv.lib.licenses;
     };
     description = "Port of Atari800 to libretro";
     license = gpl2;
+    broken = true;
   }).override {
     makefile = "Makefile";
     buildPhase = "make";
@@ -445,6 +446,7 @@ in with stdenv.lib.licenses;
     };
     description = "Port of Hatari to libretro";
     license = gpl2;
+    broken = true;
     extraBuildInputs = [ cmake SDL ];
   }).override {
     makefile = "Makefile.libretro";
@@ -701,6 +703,7 @@ in with stdenv.lib.licenses;
     };
     description = "Port of Play! to libretro";
     license = bsd2;
+    broken = true;
     extraBuildInputs = [ cmake boost ];
   }).override {
     cmakeFlags = [ "-DBUILD_PLAY=OFF -DBUILD_LIBRETRO_CORE=ON" ];
@@ -786,8 +789,8 @@ in with stdenv.lib.licenses;
     core = "snes9x";
     src = fetchRetro {
       repo = core;
-      rev = "29b78df8c9f0f48ed4605d08a187a134b3b316d6";
-      sha256 = "004h1pkxvbn4zlh8bqs6z17k04jw5wzbwklpgvmb7hbxshsi4qid";
+      rev = "bd9246ddd75a5e9f78d6189c8c57754d843630f7";
+      sha256 = "1x498ca1cck93i6v0hqxljfdlgdhf0whqrbg72nz49332c2gmbyv";
     };
     description = "Port of SNES9x git to libretro";
     license = "Non-commercial";
