From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flashplayer is not using archives
Date: Fri, 11 Dec 2015 04:19:16 +0000
Message-ID: <11571.c163835366@nixpkgs.nixlore.dev>
In-Reply-To: <11571@nixpkgs.nixlore.dev>
References: <11571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11571#issuecomment-163835366
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The workaround from #10571 should work:

``` nix
  nixpkgs.config = {
    allowUnfree = true;
    firefox.enableAdobeFlash = true;
    packageOverrides = pkgs: rec {
       flashplayer = pkgs.stdenv.lib.overrideDerivation pkgs.flashplayer (oldAttrs: {
        name = "flashplayer-11.2.202.554";
        src = pkgs.fetchurl {
          url = "http://fpdownload.adobe.com/get/flashplayer/pdc/11.2.202.554/install_flash_player_11_linux.x86_64.tar.gz";
          sha256 = "15zziclffvsa0wpygkwzbh3v367n73pmzwsnkanhg75rv28dgl3x";
        };
      });
    };
  };
```
