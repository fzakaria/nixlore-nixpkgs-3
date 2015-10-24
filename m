From: "wedens" <wedens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Adobe flash player installer resource missing
Date: Sat, 24 Oct 2015 09:24:49 +0000
Message-ID: <10571.c150778928@nixpkgs.nixlore.dev>
In-Reply-To: <10571@nixpkgs.nixlore.dev>
References: <10571@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10571#issuecomment-150778928
X-GitHub-Login: wedens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

workaround:

``` nix
  nixpkgs.config = {
    allowUnfree = true;
    firefox.enableAdobeFlash = true;
    packageOverrides = pkgs: rec {
       flashplayer = pkgs.stdenv.lib.overrideDerivation pkgs.flashplayer (oldAttrs: {
        name = "flashplayer-11.2.202.535";
        src = pkgs.fetchurl {
          url = "http://fpdownload.adobe.com/get/flashplayer/pdc/11.2.202.535/install_flash_player_11_linux.x86_64.tar.gz";
          sha256 = "13fy842plbnv4w081sbhga0jrpbwz8yydg49c2v96l2marmzw9zp";
        };
      });
    };
  };
```
