From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: lxappearance unable to save gtk2 settings
Date: Thu, 10 Aug 2017 18:11:54 +0000
Message-ID: <26909.c321630875@nixpkgs.nixlore.dev>
In-Reply-To: <26909@nixpkgs.nixlore.dev>
References: <26909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26909#issuecomment-321630875
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Nobabs27 you can try the following in your configuration.nix for reverting the package to 0.6.2:

```nix
  nixpkgs.config.packageOverrides = pkgs:
  { lxappearance = pkgs.lxappearance.overrideAttrs(old: rec {
      name = "lxappearance-0.6.2";
      src = pkgs.fetchurl {
        url = "mirror://sourceforge/project/lxde/LXAppearance/${name}.tar.xz";
        sha256 = "07r0xbi6504zjnbpan7zrn7gi4j0kbsqqfpj8v2x94gr05p16qj4";
      };
    });
  };
```

And if the themes are installed via configuration.nix as well can you try launching lxappearance with the following command and see if they are found:

```shell
$ GTK_DATA_PREFIX=/run/current-system/sw lxappearance
```
