From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Gnome 3.36
Date: Tue, 17 Mar 2020 00:50:12 +0000
Message-ID: <81626.c599822767@nixpkgs.nixlore.dev>
In-Reply-To: <81626@nixpkgs.nixlore.dev>
References: <81626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81626#issuecomment-599822767
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GNOME Flashback will be problematic. It implemented screensaver, which will allow us to remove deprecated and failing to build GNOME Screensaver (and remove the need for https://github.com/NixOS/nixpkgs/pull/76540, cc @chpatrick) but it also now depends on libpanel, causing a dependency cycle I am not particularly sure how to resolve.

```diff
--- a/pkgs/desktops/gnome-3/misc/gnome-flashback/default.nix
+++ b/pkgs/desktops/gnome-3/misc/gnome-flashback/default.nix
@@ -17,6 +17,8 @@
 , libxml2
 , pkgconfig
 , polkit
+, gdm
+, systemd
 , upower
 , wrapGAppsHook
 , writeTextFile
@@ -76,6 +78,9 @@ let
       libpulseaudio
       libxkbfile
       polkit
+      gdm
+      gnome-panel
+      systemd
       upower
       xkeyboard_config
     ];
```
