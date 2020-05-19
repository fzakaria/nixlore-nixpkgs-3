From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.03] samba: 4.11.5 -> 4.11.9
Date: Tue, 19 May 2020 09:28:53 +0000
Message-ID: <87807.c630703692@nixpkgs.nixlore.dev>
In-Reply-To: <87807@nixpkgs.nixlore.dev>
References: <87807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87807#issuecomment-630703692
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for building the deps! The failures seem to be unrelated to the PR:

meguca:
```
% nix-build -A meguca
error: Package ‘meguca-unstable-2019-03-12’ in /home/mmilata/work/nixpkgs/pkgs/servers/meguca/default.nix:45 is marked as broken, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.

(use '--show-trace' to show detailed location information)
```

obs-ndi:
```
% nix-build -A obs-ndi
these derivations will be built:
  /nix/store/3jyhg7nmragdism1zrr8cx27sqfcljjr-samba-4.11.9.drv
  /nix/store/xisb66dyb9j0206xib3yj0zybvs206mq-InstallNDISDK_v4_Linux.tar.gz.drv
  /nix/store/7320mdrn8cpwvdv9zjyf7jj8wgbrwwax-ndi-4.drv
  /nix/store/g8piz9yk1d51j0rk2ivvphvahshwh7ph-vlc-3.0.8.drv
  /nix/store/vg4g7r9lxfkx6ynw2ki743w2pnn846vl-obs-studio-24.0.6.drv
  /nix/store/zpgagybypj644jqmr8d1dhhw419z92kq-obs-ndi-4.7.1.drv
building '/nix/store/xisb66dyb9j0206xib3yj0zybvs206mq-InstallNDISDK_v4_Linux.tar.gz.drv'...
waiting for locks or build slots...

***
In order to use the NDI SDK, you need to comply with NewTek's license and
download the Linux version 4 tarball from:

https://ndi.tv/sdk/

Once you have downloaded the file, please use the following command and
re-run the installation:

nix-prefetch-url file://$PWD/InstallNDISDK_v4_Linux.tar.gz

***

builder for '/nix/store/xisb66dyb9j0206xib3yj0zybvs206mq-InstallNDISDK_v4_Linux.tar.gz.drv' failed with exit code 1
cannot build derivation '/nix/store/7320mdrn8cpwvdv9zjyf7jj8wgbrwwax-ndi-4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zpgagybypj644jqmr8d1dhhw419z92kq-obs-ndi-4.7.1.drv': 1 dependencies couldn't be built
error: build of '/nix/store/zpgagybypj644jqmr8d1dhhw419z92kq-obs-ndi-4.7.1.drv' failed
```

rabbitvcs:
```
% nix-build -A rabbitvcs
error: Package ‘python2.7-pysvn-1.8.0’ in /home/mmilata/work/nixpkgs/pkgs/development/python-modules/pysvn/default.nix:53 is marked as broken, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowBroken = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowBroken = true; }
to ~/.config/nixpkgs/config.nix.

(use '--show-trace' to show detailed location information)
```
