From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.lowresnx: init at 0-unstable-2026-09-30
Date: Fri, 01 Jan 2027 12:41:55 +0000
Message-ID: <610136.patch.ee2482b71bfb@nixpkgs.nixlore.dev>
In-Reply-To: <610136@nixpkgs.nixlore.dev>
References: <610136@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610136/commits/ee2482b71bfba87fc8412384ac5fd5f28f2b8519
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-6)
---
 .../li/libretroPackages/cores/lowresnx.nix    | 25 +++++++++++++++++++
 pkgs/by-name/li/libretroPackages/packages.nix |  2 ++
 2 files changed, 27 insertions(+)
 create mode 100644 pkgs/by-name/li/libretroPackages/cores/lowresnx.nix

diff --git a/pkgs/by-name/li/libretroPackages/cores/lowresnx.nix b/pkgs/by-name/li/libretroPackages/cores/lowresnx.nix
new file mode 100644
index 000000000000..482bf67310ff
--- /dev/null
+++ b/pkgs/by-name/li/libretroPackages/cores/lowresnx.nix
@@ -0,0 +1,25 @@
+{
+  lib,
+  fetchFromGitHub,
+  mkLibretroCore,
+}:
+mkLibretroCore {
+  core = "lowresnx";
+  version = "0-unstable-2026-09-30";
+
+  src = fetchFromGitHub {
+    owner = "timoinutilis";
+    repo = "lowres-nx";
+    rev = "63d5988f74e1eea2ecd6ea0445a8ce260b0a9822";
+    hash = "sha256-Z2JclvJrj8pzH3pDDxprWOh8TtonPdtWMlkqQrCmBlY=";
+  };
+
+  makefile = "Makefile";
+  preBuild = "cd platform/LibRetro";
+
+  meta = {
+    description = "Port of LowRes NX to libretro";
+    homepage = "https://github.com/timoinutilis/lowres-nx";
+    license = lib.licenses.zlib;
+  };
+}
diff --git a/pkgs/by-name/li/libretroPackages/packages.nix b/pkgs/by-name/li/libretroPackages/packages.nix
index be167d5ba850..14bfa66ae385 100644
--- a/pkgs/by-name/li/libretroPackages/packages.nix
+++ b/pkgs/by-name/li/libretroPackages/packages.nix
@@ -124,6 +124,8 @@ lib.makeScope newScope (self: {
 
   jollycv = self.callPackage ./cores/jollycv.nix { };
 
+  lowresnx = self.callPackage ./cores/lowresnx.nix { };
+
   lutro = self.callPackage ./cores/lutro.nix { };
 
   mame = self.callPackage ./cores/mame.nix { };
