From: "boobiesinc" <boobiesinc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cache.nixos.org sometimes unreachable
Date: Sat, 21 May 2016 12:18:34 +0000
Message-ID: <14874.c220774656@nixpkgs.nixlore.dev>
In-Reply-To: <14874@nixpkgs.nixlore.dev>
References: <14874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14874#issuecomment-220774656
X-GitHub-Login: boobiesinc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

EDIT: looks like it's this: https://github.com/NixOS/nix/blob/4f3cf06c97cb1f15c74b51b60673a0ed9af0a603/scripts/download-from-binary-cache.pl.in#L461-L469
EDIT: looks like activeRequests shouldn't go past maxParallelRequests which is `binary-caches-parallel-connections = 3` in my case, BUT since `nixPath` setting in my `configuration.nix` IS IGNORED which is why I have to pass it as an env. NIX_PATH, then I can safely deduce that this is also ignored and thus fallback to maxParallelRequests being 25 ... I guess I should add `--option` instead! So the bigger issue then is, **why are some settings in `/mnt/etc/nixos/configuration.nix` ignored!**

Why does it do [that](https://github.com/NixOS/nixpkgs/issues/14874#issuecomment-214456591) ?
It seems like it's trying to download EVERYTHING at once, instead of only 3 at a time, serially.
![virtualbox_nixos_test1_21_05_2016_15_11_56](https://cloud.githubusercontent.com/assets/19384416/15448313/b83c2028-1f66-11e6-93f8-096fb9013197.png)

![virtualbox_nixos_test1_21_05_2016_15_11_44](https://cloud.githubusercontent.com/assets/19384416/15448315/bdd36f1e-1f66-11e6-90ec-f9b2e4804c73.png)

I have set 

``` nix
nix.extraOptions = ''
 binary-caches-parallel-connections = 3
 connect-timeout = 5
'';
```

EDIT: sheet:
![sheetvirtualbox_nixos_test1_21_05_2016_15_39_43](https://cloud.githubusercontent.com/assets/19384416/15448433/504f5ca6-1f6a-11e6-84ed-3b8ca0b1ccf8.png)
