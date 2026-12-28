From: "Emmey" <contact@mistyttm.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] dolphin-emu-primehack: revert migrate override wrapper to by-name
Date: Mon, 28 Dec 2026 06:25:46 +0000
Message-ID: <608364.patch.fee65c72a29a@nixpkgs.nixlore.dev>
In-Reply-To: <608364@nixpkgs.nixlore.dev>
References: <608364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608364/commits/fee65c72a29a14466fccd7c432bd5fe30ead3979
X-GitHub-Login: Mistyttm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dolphin-emu-primehack/package.nix | 7 -------
 pkgs/top-level/all-packages.nix                   | 4 ++++
 2 files changed, 4 insertions(+), 7 deletions(-)
 delete mode 100644 pkgs/by-name/do/dolphin-emu-primehack/package.nix

diff --git a/pkgs/by-name/do/dolphin-emu-primehack/package.nix b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
deleted file mode 100644
index 9ac040b5fb6b..000000000000
--- a/pkgs/by-name/do/dolphin-emu-primehack/package.nix
+++ /dev/null
@@ -1,7 +0,0 @@
-{
-  dolphin-emu,
-}:
-
-dolphin-emu.override {
-  dolphinVariant = "primehack";
-}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 3904b9c28fa0..2513ea78bce9 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1096,6 +1096,10 @@ with pkgs;
 
   ### APPLICATIONS/EMULATORS/RETROARCH
 
+  dolphin-emu-primehack = callPackage ../by-name/do/dolphin-emu/package.nix {
+    dolphinVariant = "primehack";
+  };
+
   libretro = recurseIntoAttrs (callPackage ../by-name/li/libretroPackages/packages.nix { });
 
   retroarch = wrapRetroArch { };
