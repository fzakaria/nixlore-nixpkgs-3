From: "DarkScythe97" <darknx97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fix formatting
Date: Sat, 03 Mar 2018 03:22:06 +0000
Message-ID: <36238.patch.3e4e6b5488b1@nixpkgs.nixlore.dev>
In-Reply-To: <36238@nixpkgs.nixlore.dev>
References: <36238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36238/commits/3e4e6b5488b125dfa91debfe7aae207dc50a3e2a
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/retroarch/cores.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/misc/emulators/retroarch/cores.nix b/pkgs/misc/emulators/retroarch/cores.nix
index bc9c629d897e..4b5e118a319b 100644
--- a/pkgs/misc/emulators/retroarch/cores.nix
+++ b/pkgs/misc/emulators/retroarch/cores.nix
@@ -216,7 +216,7 @@ in with stdenv.lib.licenses;
   };
 
   higan-sfc = (mkLibRetroCore rec {
-		core = "higan-sfc";
+    core = "higan-sfc";
     src = fetchFromGitLab {
       owner = "higan";
       repo = "higan";
@@ -225,10 +225,10 @@ in with stdenv.lib.licenses;
     };
     description = "Accurate SNES / Super Famicom emulator";
     license = gpl3;
-	}).override {
-		makefile = "GNUmakefile";
-		buildPhase = "cd higan && make compiler=g++ target=libretro binary=library && cd out";
-	};
+  }).override {
+    makefile = "GNUmakefile";
+    buildPhase = "cd higan && make compiler=g++ target=libretro binary=library && cd out";
+  };
 
   mame = (mkLibRetroCore {
     core = "mame";
