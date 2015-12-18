From: "ericsagnes" <ericsagnes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: IBus input methods having no effect in GTK2
Date: Fri, 18 Dec 2015 00:58:53 +0000
Message-ID: <11558.c165627963@nixpkgs.nixlore.dev>
In-Reply-To: <11558@nixpkgs.nixlore.dev>
References: <11558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11558#issuecomment-165627963
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am on current unstable `16.03pre73316.93d8671 (Emu)` and the relevant `configuration.nix` part is:

```
  programs = {
    ibus.enable  = true;
    ibus.plugins = with pkgs; [ ibus-anthy ];
  };
```

I also have a few packageOverrides that are unrelated to ibus but needed to use the current unstable on my machine:

```
    packageOverrides = pkgs: rec {
      flashplayer = pkgs.stdenv.lib.overrideDerivation pkgs.flashplayer (oldAttrs: {
        name = "flashplayer-11.2.202.554";
        src  = pkgs.fetchurl {
          url    = "http://fpdownload.adobe.com/get/flashplayer/pdc/11.2.202.554/install_flash_player_11_linux.x86_64.tar.gz";
          sha256 = "15zziclffvsa0wpygkwzbh3v367n73pmzwsnkanhg75rv28dgl3x";
        };
      });
      signing-party = pkgs.stdenv.lib.overrideDerivation pkgs.signing-party (oldAttrs: {
        name = "signing-party-2.1";
        src  = pkgs.fetchurl {
          url    = "mirror://debian/pool/main/s/signing-party/signing-party_2.1.orig.tar.gz";
          sha256 = "0pcni3mf92503bqknwlsvv1f5gz23dmzwas2j8g2fk7afjd891ya";
        };
      });
    };
```

ibus requires `dconf` at runtime to save settings, so in case you don't have it, installing it could help.

You also can check that the environment variables are correctly set:

```
printenv | grep ibus
XMODIFIERS=@im=ibus
QT_IM_MODULE=ibus
GTK_IM_MODULE=ibus
IBUS_COMPONENT_PATH=/nix/store/1lr02jj1lgikdk4p46iq8ax6nfm2nq1q-ibus-env/share/ibus/component
```

Restarting the X11 session can sometimes help fix things.
