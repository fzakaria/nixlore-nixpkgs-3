From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Chromium with flash enabled as binary
Date: Mon, 20 Jul 2015 18:26:15 +0000
Message-ID: <8877.c122976087@nixpkgs.nixlore.dev>
In-Reply-To: <8877@nixpkgs.nixlore.dev>
References: <8877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8877#issuecomment-122976087
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, can't reproduce and if that's the case it's a bug, because the plugins are built separately and only passed via flag. Differences in store path requisites of `chromiumBeta` with and without pepper-flash:
``` sh-session
$ diff =(nix-store -qR $(nix-build -E '(import <nixpkgs> {}).chromiumBeta.override { enablePepperFlash = false; }') | sort) \
       =(nix-store -qR $(nix-build -E '(import <nixpkgs> {}).chromiumBeta.override { enablePepperFlash = true;  }') | sort)   
54d53
< /nix/store/ai4zwknacrk1dwf2x5yha8ircr72qb9b-chromium-beta-44.0.2403.61
78a78
> /nix/store/hn3bpx9kdv0svwfkm7m7g29k9vx9sn22-chromium-beta-44.0.2403.61
139a140
> /nix/store/zr8da3ljj2cjiaz5d5bv8bqa9w6jdq69-chromium-binary-plugins-flash
$
```
Where `/nix/store/ai4zwknacrk1dwf2x5yha8ircr72qb9b-chromium-beta-44.0.2403.61` and `/nix/store/hn3bpx9kdv0svwfkm7m7g29k9vx9sn22-chromium-beta-44.0.2403.61` are the paths for the wrappers:
``` sh-session
$ find /nix/store/ai4zwknacrk1dwf2x5yha8ircr72qb9b-chromium-beta-44.0.2403.61 -type f -exec cat {} +
#! /nix/store/dbxpkswwc7rh6g1iy6dwqklzw39hihb1-bash-4.3-p33/bin/bash -e
exec /nix/store/hlq1zpy9qhzyf8gc7q9bfniccibkipjl-chromium-44.0.2403.61/libexec/chromium/chromium "${extraFlagsArray[@]}" "$@"
[Desktop Entry]
Type=Application
Exec=chromium
Icon=/nix/store/hlq1zpy9qhzyf8gc7q9bfniccibkipjl-chromium-44.0.2403.61/share/icons/hicolor/48x48/apps/chromium.png
Comment=An open source web browser from Google
Terminal=false
Name=Chromium
GenericName=Web browser
MimeType=text/html;text/xml;application/xhtml+xml;x-scheme-handler/http;x-scheme-handler/https;x-scheme-handler/ftp;x-scheme-handler/mailto;x-scheme-handler/webcal;x-scheme-handler/about;x-scheme-handler/unknown
Categories=Network;WebBrowser
```
``` sh-session
$ find /nix/store/hn3bpx9kdv0svwfkm7m7g29k9vx9sn22-chromium-beta-44.0.2403.61 -type f -exec cat {} +
#! /nix/store/dbxpkswwc7rh6g1iy6dwqklzw39hihb1-bash-4.3-p33/bin/bash -e
exec /nix/store/hlq1zpy9qhzyf8gc7q9bfniccibkipjl-chromium-44.0.2403.61/libexec/chromium/chromium --ppapi-flash-path='/nix/store/zr8da3ljj2cjiaz5d5bv8bqa9w6jdq69-chromium-binary-plugins-flash/lib/libpepflashplayer.so' --ppapi-flash-version=18.0.0.194 "${extraFlagsArray[@]}" "$@"
[Desktop Entry]
Type=Application
Exec=chromium
Icon=/nix/store/hlq1zpy9qhzyf8gc7q9bfniccibkipjl-chromium-44.0.2403.61/share/icons/hicolor/48x48/apps/chromium.png
Comment=An open source web browser from Google
Terminal=false
Name=Chromium
GenericName=Web browser
MimeType=text/html;text/xml;application/xhtml+xml;x-scheme-handler/http;x-scheme-handler/https;x-scheme-handler/ftp;x-scheme-handler/mailto;x-scheme-handler/webcal;x-scheme-handler/about;x-scheme-handler/unknown
Categories=Network;WebBrowser
```
