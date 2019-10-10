From: "samdoshi" <samdoshi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picard: 2.2.1 -> 2.2.2
Date: Thu, 10 Oct 2019 06:49:02 +0000
Message-ID: <70854.c540413211@nixpkgs.nixlore.dev>
In-Reply-To: <70854@nixpkgs.nixlore.dev>
References: <70854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70854#issuecomment-540413211
X-GitHub-Login: samdoshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, thanks for taking the time to review, that error is related to the experimental built-in player, the warning also exists with the current version:

```
$ nix-shell -p picard --run picard
Warning: config file 2.2.2.final0 was created by a more recent version of Picard (current is 2.2.1.final0)
W: 07:31:26,001 /nix/store/09zh7ygsg93157r8fdk4jgjp0l81l0mp-picard-2.2.1/lib/python3.7/site-packages/picard/ui/playertoolbar.__init__:98: Internal player: unavailable, cannot import name 'QtMultimedia' from 'PyQt5' (/nix/store/6hd6aqf18cw3gsmmfaypdn6ldd8ygk86-python3.7-PyQt5.sip-4.19.18/lib/python3.7/site-packages/PyQt5/__init__.py)
```

It is easy enough to get rid of the warning by adding `qtmultimedia` to the derivation:

```diff --git a/pkgs/applications/audio/picard/default.nix b/pkgs/applications/audio/picard/default.nix
index dc1118f47e0..fc49e91d414 100644
--- a/pkgs/applications/audio/picard/default.nix
+++ b/pkgs/applications/audio/picard/default.nix
@@ -13,10 +13,10 @@ in pythonPackages.buildPythonApplication rec {
     sha256 = "1iibkvwpj862wcrl0fmyi6qhcgx4q5ay63yr0zyg0bkqgcka0gpr";
   };
 
-  nativeBuildInputs = [ gettext qt5.wrapQtAppsHook qt5.qtbase ];
+  nativeBuildInputs = [ gettext qt5.wrapQtAppsHook qt5.qtbase qt5.qtmultimedia ];
 
   propagatedBuildInputs = with pythonPackages; [
-    pyqt5
+    pyqt5_with_qtmultimedia
     mutagen
     chromaprint
     discid
```

Then you'll be able to enable the player toolbar, however it doesn't work properly (no-audio, no progress bar). I can't tell if this is an issue with NixOS, or with Picard. Either way, it is explicitly an optional feature (e.g. Debian and Arch Linux both list the dependency on `qtmultimedia` as optional).

There is some info on the player toolbar here: https://tickets.metabrainz.org/browse/PICARD-1488

At some point I might try debugging the feature to get it to work, but so far it's not even producing anything in the debug logs, so it might be a while...
