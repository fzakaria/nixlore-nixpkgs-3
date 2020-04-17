From: "Symphorien Gibol" <symphorien+git@xlumurb.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paperwork: unmark as broken on x86
Date: Fri, 17 Apr 2020 10:06:04 +0000
Message-ID: <85436.patch.b27ac9305405@nixpkgs.nixlore.dev>
In-Reply-To: <85436@nixpkgs.nixlore.dev>
References: <85436@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85436/commits/b27ac930540562d9b7f33d14ff9aa6a05d4d0009
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/paperwork/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/office/paperwork/default.nix b/pkgs/applications/office/paperwork/default.nix
index 2dde374e1541..9aeb40b6c147 100644
--- a/pkgs/applications/office/paperwork/default.nix
+++ b/pkgs/applications/office/paperwork/default.nix
@@ -2,6 +2,7 @@
 , aspellDicts, buildEnv
 , gnome3, librsvg
 , xvfb_run, dbus, libnotify
+, stdenv
 }:
 
 python3Packages.buildPythonApplication rec {
@@ -77,6 +78,6 @@ python3Packages.buildPythonApplication rec {
     license = lib.licenses.gpl3Plus;
     maintainers = [ lib.maintainers.aszlig ];
     platforms = lib.platforms.linux;
-    broken = true;
+    broken = stdenv.isAarch64;
   };
 }
