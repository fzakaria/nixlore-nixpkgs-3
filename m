From: =?utf-8?q?Micha=C5=82_Krzysztof_Feiler?= <m@mikf.pl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cwm: added maintainer "mkf", firstly declaring in maintainer-list
Date: Sun, 29 Sep 2019 12:45:20 +0000
Message-ID: <70018.patch.0b0f805882bf@nixpkgs.nixlore.dev>
In-Reply-To: <70018@nixpkgs.nixlore.dev>
References: <70018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70018/commits/0b0f805882bf7d168540b1a0342517bf941925cd
X-GitHub-Login: mkf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 5de195fc681a6d663769c35091ba21962180583d)
(cherry picked from commit 0838eeb0edf0f2e842c3a006de32b27c1bc3dca9)
---
 maintainers/maintainer-list.nix                   | 9 +++++++++
 pkgs/applications/window-managers/cwm/default.nix | 8 ++++----
 2 files changed, 13 insertions(+), 4 deletions(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index 6cb9d07fe93b..bf693ad96cee 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -4217,6 +4217,15 @@
     githubId = 5698461;
     name = "Maciej Kazulak";
   };
+  mkf = {
+    email = "m@mikf.pl";
+    github = "mkf";
+    name = "Michał Krzysztof Feiler";
+    keys = [{
+      longkeyid = "rsa4096/0xE35C2D7C2C6AC724";
+      fingerprint = "1E36 9940 CC7E 01C4 CFE8  F20A E35C 2D7C 2C6A C724";
+    }];
+  };
   mkg = {
     email = "mkg@vt.edu";
     github = "mkgvt";
diff --git a/pkgs/applications/window-managers/cwm/default.nix b/pkgs/applications/window-managers/cwm/default.nix
index 84df53b8c8d7..c109cd5cb68a 100644
--- a/pkgs/applications/window-managers/cwm/default.nix
+++ b/pkgs/applications/window-managers/cwm/default.nix
@@ -19,9 +19,9 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "A lightweight and efficient window manager for X11";
-    homepage = "https://github.com/leahneukirchen/cwm";
-    maintainers = with maintainers; [ "0x4A6F" ];
-    license = licenses.isc;
-    platforms = platforms.linux;
+    homepage    = "https://github.com/leahneukirchen/cwm";
+    maintainers = with maintainers; [ "0x4A6F" mkf ];
+    license     = licenses.isc;
+    platforms   = platforms.linux;
   };
 }
