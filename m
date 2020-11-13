From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incredibly ugly font rendering in NixOS when anti-aliasing is disabled
Date: Fri, 13 Nov 2020 10:55:40 +0000
Message-ID: <30085.c726697973@nixpkgs.nixlore.dev>
In-Reply-To: <30085@nixpkgs.nixlore.dev>
References: <30085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30085#issuecomment-726697973
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i have:

```nix
  fonts = {
    fonts = with pkgs; [
      (nerdfonts.override { fonts = [ "Hack" ]; })
      noto-fonts
      noto-fonts-cjk
      noto-fonts-emoji
      noto-fonts-extra
    ];
  };
```

nixos-unstable

google-chrome:

```nix
    chromium = {
      enable = true;

      extensions = [
        "ecabifbgmdmgdllomnfinbmaellmclnh" # reader view
        "madlgmccpddkhohkdobabokeecnjonhl" # krypton
        "nngceckbapebfimnlniiiahkandclblb" # bitwarden
        "cjpalhdlnbpafiamejdnhcphjbkeiagm" # ublock origin
        "gcbommkclmclpchllfjekcdonpmejbdp" # https everywhere
        "bkdgflcldnnnapblkhphbgpggdiikppg" # ddg
      ];

      extraOpts = {
        "BrowserSignin" = 0;
        "SyncDisabled" = true;
        "PasswordManagerEnabled" = false;
      };
    };
  };
```

and when unfocused this looks so horrible:

![image](https://user-images.githubusercontent.com/75213/99064991-65103e80-25af-11eb-83c6-19d10a62ac97.png)
