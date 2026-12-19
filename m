From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] czkawka-full: migrate override wrapper to by-name
Date: Sat, 19 Dec 2026 16:20:12 +0000
Message-ID: <604719.patch.32f384c96303@nixpkgs.nixlore.dev>
In-Reply-To: <604719@nixpkgs.nixlore.dev>
References: <604719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604719/commits/32f384c96303b7e568347c183407d28a54d03196
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cz/czkawka-full/package.nix | 8 ++++++++
 pkgs/top-level/all-packages.nix          | 4 ----
 2 files changed, 8 insertions(+), 4 deletions(-)
 create mode 100644 pkgs/by-name/cz/czkawka-full/package.nix

diff --git a/pkgs/by-name/cz/czkawka-full/package.nix b/pkgs/by-name/cz/czkawka-full/package.nix
new file mode 100644
index 000000000000..1f615d18dbe9
--- /dev/null
+++ b/pkgs/by-name/cz/czkawka-full/package.nix
@@ -0,0 +1,8 @@
+{
+  czkawka,
+  ffmpeg,
+}:
+
+czkawka.wrapper.override {
+  extraPackages = [ ffmpeg ];
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 399c3cb87b32..3352b0a9a3fc 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -1383,10 +1383,6 @@ with pkgs;
 
   coloredlogs = with python3Packages; toPythonApplication coloredlogs;
 
-  czkawka-full = czkawka.wrapper.override {
-    extraPackages = [ ffmpeg ];
-  };
-
   inherit (callPackages ../tools/misc/coreboot-utils { })
     msrtool
     cbmem
