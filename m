From: "Jeff Simpson" <jeff@syncrodoka.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Add curl dependency to Slack for calls
Date: Wed, 08 Mar 2017 12:54:38 +0000
Message-ID: <23636.patch.01bb228b2a1a@nixpkgs.nixlore.dev>
In-Reply-To: <23636@nixpkgs.nixlore.dev>
References: <23636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23636/commits/01bb228b2a1a2b2893bd5845b241a3ca0317a219
X-GitHub-Login: fooblahblah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../networking/instant-messengers/slack/default.nix            | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/networking/instant-messengers/slack/default.nix b/pkgs/applications/networking/instant-messengers/slack/default.nix
index fa0c72f0ca05..59ce03cc0f45 100644
--- a/pkgs/applications/networking/instant-messengers/slack/default.nix
+++ b/pkgs/applications/networking/instant-messengers/slack/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, dpkg
-, alsaLib, atk, cairo, cups, dbus, expat, fontconfig, freetype, glib, gnome2
+, alsaLib, atk, cairo, cups, curl, dbus, expat, fontconfig, freetype, glib, gnome2
 , libnotify, nspr, nss, systemd, xorg }:
 
 let
@@ -11,6 +11,7 @@ let
     atk
     cairo
     cups
+    curl
     dbus
     expat
     fontconfig
