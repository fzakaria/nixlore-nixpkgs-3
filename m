From: "Pasquale" <p3dimaria@hotmail.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] added meta attribute
Date: Sun, 24 Nov 2019 23:01:52 +0000
Message-ID: <74085.patch.b843d57f9f19@nixpkgs.nixlore.dev>
In-Reply-To: <74085@nixpkgs.nixlore.dev>
References: <74085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74085/commits/b843d57f9f196be09a0119d831b958b2aa80fe3e
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/misc/plasma-hud/default.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/misc/plasma-hud/default.nix b/pkgs/misc/plasma-hud/default.nix
index 281a28d9e892..880c849512e5 100644
--- a/pkgs/misc/plasma-hud/default.nix
+++ b/pkgs/misc/plasma-hud/default.nix
@@ -1,4 +1,4 @@
-{python3, fetchFromGitHub, rofi, gobject-introspection}:
+{lib, python3, fetchFromGitHub, rofi, gobject-introspection}:
 with python3.pkgs;
 buildPythonApplication rec{
   pname = "plasma-hud";
@@ -29,4 +29,10 @@ buildPythonApplication rec{
     cp -r {$src/usr/lib/plasma-hud,$out/bin}/plasma-hud
     cp -r {$src,$out}/etc
   '';
+  meta = with lib;{
+    license = licenses.gpl2;
+    homepage = "https://github.com/Zren/plasma-hud";
+    platforms = platforms.unix;
+    description = "Run menubar commands, much like the Unity 7 Heads-Up Display (HUD)";
+  };
 }
