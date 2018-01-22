From: "michalrus" <michalrus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add haskell-ide-engine.
Date: Mon, 22 Jan 2018 16:59:17 +0000
Message-ID: <32947.c359491863@nixpkgs.nixlore.dev>
In-Reply-To: <32947@nixpkgs.nixlore.dev>
References: <32947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32947#issuecomment-359491863
X-GitHub-Login: michalrus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, I can’t build it on current unstable, 5402412b97247bcc0d2b693e159d55d114d1327b:

```
Warning:
    This package indirectly depends on multiple versions of the same package. This is very likely to cause a compile failure.
      package ghc-mod-core (ghc-mod-core-5.9.0.0) requires haskell-src-exts-1.19.1-GkJUFo8Rp3b1KlAdoTXU6c
      package hlint (hlint-2.0.15-DnfSXCOnlvhJh25E4Cb1Bg) requires haskell-src-exts-1.20.1-835K5nW7Qg0K3DUFrUYhiW
      package haskell-src-exts-util (haskell-src-exts-util-0.2.1.2-4UhAxVuyQajDfxD9gJGXOC) requires haskell-src-exts-1.20.1-835K5nW7Qg0K3DUFrUYhiW

*** abort because of serious configure-time warning from Cabal
builder for ‘/nix/store/bkry8lqkj605av0ybmi1qismb42h5j4w-ghc-mod-core-5.9.0.0.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/mk2i2g7lgg4f7lwpf0m1jbr2idv282f8-haskell-ide-engine-0.1.0.0.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/mk2i2g7lgg4f7lwpf0m1jbr2idv282f8-haskell-ide-engine-0.1.0.0.drv’ failed
```
