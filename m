From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehmgc: 7.6.6 -> 7.6.8
Date: Wed, 05 Sep 2018 02:06:38 +0000
Message-ID: <45708.c418575667@nixpkgs.nixlore.dev>
In-Reply-To: <45708@nixpkgs.nixlore.dev>
References: <45708@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45708#issuecomment-418575667
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> warning: unable to download 'https://cache.nixos.org/nar/1x49h2vn3fcpq5rlxjim6lwfcdjpcyk0l20qr8vhw10nyvdjvyfm.nar.xz': Error in the HTTP2 framing layer (16); retrying in 2051 ms
> warning: unable to download 'https://cache.nixos.org/nar/1nbj7b5hrrg2wnsx9k57p7s55gf17r3crq3byc9r9sm825vbk507.nar.xz': HTTP error 200 (curl error: Failure when receiving data from the peer); retrying in 682 ms
> warning: unable to download 'https://cache.nixos.org/nar/1nbj7b5hrrg2wnsx9k57p7s55gf17r3crq3byc9r9sm825vbk507.nar.xz': Timeout was reached (28); retrying in 1147 ms
> warning: unable to download 'https://cache.nixos.org/nar/1x49h2vn3fcpq5rlxjim6lwfcdjpcyk0l20qr8vhw10nyvdjvyfm.nar.xz': Timeout was reached (28); retrying in 4159 ms
> warning: unable to download 'https://cache.nixos.org/nar/1cb8rw2rprr38yx7nhc8gi1nmag1d3qpspznkg7by6v5a10vqbqj.nar.xz': HTTP error 200 (curl error: Timeout was reached); retrying in 1022 ms
> warning: unable to download 'https://cache.nixos.org/nar/1nbj7b5hrrg2wnsx9k57p7s55gf17r3crq3byc9r9sm825vbk507.nar.xz': Timeout was reached (28); retrying in 2408 ms
> error 9 while decompressing xz file
> cannot build derivation '/nix/store/ivdjslg4a2qlzlf2yvnlb9sadm6nin5g-nix-2.1.drv': 2 dependencies couldn't be built
> cannot build derivation '/nix/store/4vgpn3nj5pgvqgs9aw0p1fqfd6msmf33-nix-2.1pre6377_954d1f4d.drv': 3 dependencies couldn't be built
> error: build of '/nix/store/4vgpn3nj5pgvqgs9aw0p1fqfd6msmf33-nix-2.1pre6377_954d1f4d.drv', '/nix/store/ivdjslg4a2qlzlf2yvnlb9sadm6nin5g-nix-2.1.drv' failed

This is no good (and unrelated to this PR)! Looks like it's happening on a non-release version of Nix, `nix --version` on the aarch64 borg builder:

```
nix (Nix) 2.1pre6338_45bcf541
```

@grahamc perhaps we should try either 2.1 (latest release) or bump to latest master?
