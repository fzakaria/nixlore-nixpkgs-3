From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Running Docker image on a Mac
Date: Wed, 17 Oct 2018 21:40:30 +0000
Message-ID: <48572.c430799467@nixpkgs.nixlore.dev>
In-Reply-To: <48572@nixpkgs.nixlore.dev>
References: <48572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48572#issuecomment-430799467
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This error is because you're trying to build shadow for darwin, not linux so this can't work. Substituting (or building using distributed builds) the linux version should work.
```
$ nix-build '<nixpkgs>' -A shadow --option system x86_64-linux                                                                                                                                               /src/nixpkgs
these paths will be fetched (9.85 MiB download, 42.24 MiB unpacked):
  /nix/store/309935n6blq8bsmvr4k6hh6v6k1y2wra-db-4.8.30
  /nix/store/9laz2vk6x8p7zns135ywd5wds610abvl-shadow-4.6
  /nix/store/ba45raq8b5yki9jghdlrmizhnvxgwc44-gcc-7.3.0-lib
  /nix/store/cd349r7zb8w1xps63fhbrh4sw76w22kx-linux-pam-1.3.0
  /nix/store/cxfnr73w6k1iw0k29gm1ji70nmxjzlj4-zlib-1.2.11
  /nix/store/hhsyfa5l26ys7m5c1j4fjsr3l323g83w-glibc-2.27
  /nix/store/j1358d47fqdz3ia48dxsl4bylfqr36yw-glibc-2.27-bin
  /nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23
  /nix/store/yg9didbgn4ymx7zzd6k228ahvfj7isan-cracklib-2.9.6
copying path '/nix/store/hhsyfa5l26ys7m5c1j4fjsr3l323g83w-glibc-2.27' from 'https://cache.nixos.org'...
copying path '/nix/store/ba45raq8b5yki9jghdlrmizhnvxgwc44-gcc-7.3.0-lib' from 'https://cache.nixos.org'...
copying path '/nix/store/nii7pk6pv4x4as7vsxbvwyzjn67vax6r-bash-4.4-p23' from 'https://cache.nixos.org'...
copying path '/nix/store/j1358d47fqdz3ia48dxsl4bylfqr36yw-glibc-2.27-bin' from 'https://cache.nixos.org'...
copying path '/nix/store/cxfnr73w6k1iw0k29gm1ji70nmxjzlj4-zlib-1.2.11' from 'https://cache.nixos.org'...
copying path '/nix/store/yg9didbgn4ymx7zzd6k228ahvfj7isan-cracklib-2.9.6' from 'https://cache.nixos.org'...
copying path '/nix/store/309935n6blq8bsmvr4k6hh6v6k1y2wra-db-4.8.30' from 'https://cache.nixos.org'...
copying path '/nix/store/cd349r7zb8w1xps63fhbrh4sw76w22kx-linux-pam-1.3.0' from 'https://cache.nixos.org'...
copying path '/nix/store/9laz2vk6x8p7zns135ywd5wds610abvl-shadow-4.6' from 'https://cache.nixos.org'...
/nix/store/9laz2vk6x8p7zns135ywd5wds610abvl-shadow-4.6
```
