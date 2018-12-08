From: "eyjhbb@gmail.com" <eyjhbb@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] displaylink: readded --no-block to patch and fixed patch filename
Date: Sat, 08 Dec 2018 23:21:24 +0000
Message-ID: <51760.patch.879ac57f2896@nixpkgs.nixlore.dev>
In-Reply-To: <51760@nixpkgs.nixlore.dev>
References: <51760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51760/commits/879ac57f289632c133bb38c65ebace82a0d01c3e
X-GitHub-Login: eyJhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/displaylink/default.nix          | 2 +-
 pkgs/os-specific/linux/displaylink/udev-installer.patch | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/displaylink/default.nix b/pkgs/os-specific/linux/displaylink/default.nix
index d1bd7defb3f2..56afd3339cce 100644
--- a/pkgs/os-specific/linux/displaylink/default.nix
+++ b/pkgs/os-specific/linux/displaylink/default.nix
@@ -40,7 +40,7 @@ in stdenv.mkDerivation rec {
   '';
 
   patches = [ (substituteAll {
-    src = ./fix-script.patch;
+    src = ./udev-installer.patch;
     inherit systemd;
   })];
 
diff --git a/pkgs/os-specific/linux/displaylink/udev-installer.patch b/pkgs/os-specific/linux/displaylink/udev-installer.patch
index 9a58125df373..3e62e20c3150 100644
--- a/pkgs/os-specific/linux/displaylink/udev-installer.patch
+++ b/pkgs/os-specific/linux/displaylink/udev-installer.patch
@@ -5,7 +5,7 @@
  start_service()
  {
 -  systemctl start dlm
-+  @systemd@/bin/systemctl start dlm
++  @systemd@/bin/systemctl start --no-block dlm
  }
  
  stop_service()
