From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/2]_gnome-video-effects:_0.4.3_=E2=86=92_0.5.0?=
Date: Mon, 19 Aug 2019 16:49:09 +0000
Message-ID: <66934.c522660679@nixpkgs.nixlore.dev>
In-Reply-To: <66934@nixpkgs.nixlore.dev>
References: <66934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66934#issuecomment-522660679
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, from how they substitute the .pc file in meson `datarootdir` isn't relative to `${prefix}` anymore
```diff
--- ./result/share/pkgconfig/gnome-video-effects.pc	1969-12-31 19:00:01.000000000 -0500
+++ /nix/store/27ml1s87l109aircbf47aigjcqsjd346-gnome-video-effects-0.5.0/share/pkgconfig/gnome-video-effects.pc	1969-12-31 19:00:01.000000000 -0500
@@ -1,7 +1,7 @@
-prefix = /nix/store/rxg02n90vc3y4nqjl296lkmrpamjik4q-gnome-video-effects-0.4.3
-datarootdir = ${prefix}/share
+prefix = /nix/store/27ml1s87l109aircbf47aigjcqsjd346-gnome-video-effects-0.5.0
+datarootdir = /nix/store/27ml1s87l109aircbf47aigjcqsjd346-gnome-video-effects-0.5.0/share/gnome-video-effects
 effectsdir = ${datarootdir}/gnome-video-effects
 
 Name: gnome-video-effects
 Description: A collection of GStreamer effects to be used in different GNOME Modules
-Version: 0.4.3
+Version: 0.5.0

```

and it looks like `effectsdir` will be a non-existent path?
