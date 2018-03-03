From: "DarkScythe97" <darknx97@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] libretro: add higan-sfc core
Date: Sat, 03 Mar 2018 03:22:04 +0000
Message-ID: <36238.patch.e61c8e735584@nixpkgs.nixlore.dev>
In-Reply-To: <36238@nixpkgs.nixlore.dev>
References: <36238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36238/commits/e61c8e735584ef8ffbbcf25f1998db28304c6690
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/emulators/retroarch/cores.nix | 14 ++++++++++++++
 pkgs/top-level/all-packages.nix         |  1 +
 2 files changed, 15 insertions(+)

diff --git a/pkgs/misc/emulators/retroarch/cores.nix b/pkgs/misc/emulators/retroarch/cores.nix
index 090942371d73..dffc5351d410 100644
--- a/pkgs/misc/emulators/retroarch/cores.nix
+++ b/pkgs/misc/emulators/retroarch/cores.nix
@@ -215,6 +215,20 @@ in with stdenv.lib.licenses;
     license = "Non-commercial";
   };
 
+  higan-sfc = (mkLibRetroCore rec {
+		core = "higan-sfc";
+		src = fetchgit {
+			url = "https://gitlab.com/higan/higan.git";
+			rev = "d3f592013a27cb78f17d84f90a6be6cf6f6af1d1";
+			sha256 = "19d4cbwg8d085xq5lmql4v5l4ckgwqzc59ha5yfgv3w4qfp4dmij";
+		};
+    description = "Accurate SNES / Super Famicom emulator";
+    license = gpl3;
+	}).override {
+		makefile = "GNUmakefile";
+		buildPhase = "cd higan && make compiler=g++ target=libretro binary=library && cd out";
+	};
+
   mame = (mkLibRetroCore {
     core = "mame";
     src = fetchRetro {
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 99232bf8ea30..c1ed8427aee1 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -18127,6 +18127,7 @@ with pkgs;
       ++ optional (cfg.enableFceumm or false) fceumm
       ++ optional (cfg.enableGambatte or false) gambatte
       ++ optional (cfg.enableGenesisPlusGX or false) genesis-plus-gx
+      ++ optional (cfg.enableHiganSFC or false) higan-sfc
       ++ optional (cfg.enableMAME or false) mame
       ++ optional (cfg.enableMGBA or false) mgba
       ++ optional (cfg.enableMupen64Plus or false) mupen64plus
