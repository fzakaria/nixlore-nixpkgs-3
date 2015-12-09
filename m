From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flashplayer is not using archives
Date: Wed, 09 Dec 2015 08:58:41 +0000
Message-ID: <11571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11571
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`flashplayer` src is currently set to http://fpdownload.adobe.com/get/ that only seems to keep the latest version.
It means that if a user tries to build from source after upstream has pushed a new version, the build will fail due to the source file not found.

Adobe provides an [archive](https://helpx.adobe.com/flash-player/kb/archived-flash-player-versions.html) page that could be used to avoid this problem.

As `flashplugin` is not currently in the binary cache, doing a `nixos-rebuild switch` on current nixos-unstable triggers source building and fails with the following error:

```
curl: (22) The requested URL returned error: 404 Not Found
error: cannot download install_flash_player_11_linux.x86_64.tar.gz from any mirror
builder for ‘/nix/store/sfp13idhcd1r69gqf0x91pw1b0hgl8y1-install_flash_player_11_linux.x86_64.tar.gz.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/alfp7k7qqhx3axviarfa6in5rwgfvrif-flashplayer-11.2.202.540.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/law42xkripv7cr7k52hvcqzrc66abz5d-firefox-with-plugins-42.0.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/c94g6crlgba972878g46716ls1zds6m5-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/00vkap9hkpg2qiwkd4y8nj1cpsmvl8cm-nixos-system-alpha-16.03pre73106.b1dca6c.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/00vkap9hkpg2qiwkd4y8nj1cpsmvl8cm-nixos-system-alpha-16.03pre73106.b1dca6c.drv’ failed
```

Using archives would prevent issues like #10571 to happen in the future.

cc flashplayer maintainer @enolan 

PS: I made an example of what could look like the derivation using the archives [here](http://nixpaste.lbr.uno/qQlkKzt0) (building, not tested).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/11571
