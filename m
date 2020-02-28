From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] codimd: 1.5.0 -> 1.6.0
Date: Fri, 28 Feb 2020 13:18:50 +0000
Message-ID: <81281.r366389592@nixpkgs.nixlore.dev>
In-Reply-To: <81281@nixpkgs.nixlore.dev>
References: <81281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81281#pullrequestreview-366389592
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce ofborg's hash-mismatch locally as well:

```
js-sequence-diagrams-b9afa03> removing `.git'...
hash mismatch in fixed-output derivation '/nix/store/0h754dqachgmhs9pasv4i4fs0i0iwi3s-js-sequence-diagrams-b9afa03':
  wanted: sha256:1fg3xsyndh7lnd9hqxazv2p01l2p6q5pv72scrcrrf2arbizgk35
  got:    sha256:12v57bdld5a2550xvqh1rcinpld48awgd1s0gbny7z0b0z827ggw
cannot build derivation '/nix/store/m254cqvk82fq5wv6dhh2l5s1i347nki5-js-sequence-diagrams.git.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mzdxk9jlgbgn5xj2v3rd0x13gxlp2wan-offline.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jp6gkgri19107rjzq73i2bi6ca9g3gvx-CodiMD-modules-1.6.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wcqxgvk65g06h1pwg9vm0p28agz6m0sc-codimd.drv': 1 dependencies couldn't be built
[265 built (1 failed), 1219 copied (103.5 MiB), 59.7 MiB DL]
error: build of '/nix/store/wcqxgvk65g06h1pwg9vm0p28agz6m0sc-codimd.drv' failed
```
