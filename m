From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] dolphin-emu-primehack: migrate override wrapper to by-name
Date: Mon, 28 Dec 2026 00:55:23 +0000
Message-ID: <608285.patch.1be8f8fb9815@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/1be8f8fb9815606fb87373dea3b7127d9f6f6910
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/dolphin-emu-primehack/package.nix | 7 +++++++
 pkgs/top-level/all-packages.nix                   | 4 ----
 2 files changed, 7 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/do/dolphin-emu-primehack/package.nix

diff --git a/pkgs/by-name/do/dolphin-emu-primehack/package.nix b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
new file mode 100644
index 000000000000..9ac040b5fb6b
--- /dev/null
+++ b/pkgs/by-name/do/dolphin-emu-primehack/package.nix
@@ -0,0 +1,7 @@
+{
+  dolphin-emu,
+}:
+
+dolphin-emu.override {
+  dolphinVariant = "primehack";
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2513ea78bce9..3904b9c28fa0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1096,10 +1096,6 @@ with pkgs;
 
   ### APPLICATIONS/EMULATORS/RETROARCH
 
-  dolphin-emu-primehack = callPackage ../by-name/do/dolphin-emu/package.nix {
-    dolphinVariant = "primehack";
-  };
-
   libretro = recurseIntoAttrs (callPackage ../by-name/li/libretroPackages/packages.nix { });
 
   retroarch = wrapRetroArch { };
