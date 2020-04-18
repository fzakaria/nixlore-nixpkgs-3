From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xfce.parole: add gst-libav
Date: Sat, 18 Apr 2020 18:08:37 +0000
Message-ID: <85505.patch.22d0cbc2c01f@nixpkgs.nixlore.dev>
In-Reply-To: <85505@nixpkgs.nixlore.dev>
References: <85505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85505/commits/22d0cbc2c01fc299ba918da72ba9d1b4db5bb8e0
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://discourse.nixos.org/t/parole-probably-missing-gst-all-1-gst-libav/6743
https://bugzilla.redhat.com/show_bug.cgi?id=1269084
---
 pkgs/desktops/xfce/applications/parole/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/desktops/xfce/applications/parole/default.nix b/pkgs/desktops/xfce/applications/parole/default.nix
index 20b899165f09..d94562601bad 100644
--- a/pkgs/desktops/xfce/applications/parole/default.nix
+++ b/pkgs/desktops/xfce/applications/parole/default.nix
@@ -19,6 +19,7 @@ mkXfceDerivation {
   buildInputs = with gst_all_1; [
     dbus
     dbus-glib
+    gst-libav
     gst-plugins-bad
     gst-plugins-base
     gst-plugins-good
