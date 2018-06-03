From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How are you supposed to use fetchpatch?
Date: Sun, 03 Jun 2018 08:54:00 +0000
Message-ID: <41401.c394147334@nixpkgs.nixlore.dev>
In-Reply-To: <41401@nixpkgs.nixlore.dev>
References: <41401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41401#issuecomment-394147334
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You can use `nix-prefetch-url` to determine sha256.

Or, when building, Nix errors with wrong sha256, it throws error:
```
fixed-output derivation produced path '/nix/store/8x6gjhdp9yww8cb589q0cqlg9wz1amaj-at-spi2-atk-2.26.2.tar.xz' with sha256 hash '0vkan52ab9vrkknnv8y4f1cspk8x7xd10qx92xk9ys71p851z2b1' instead of the expected hash '00akn52ab9vrkknnv8y4f1cspk8x7xd10qx92xk9ys71p851z200'
cannot build derivation '/nix/store/fnrv8b63wqy3p60yrdwgvg9hcrcy2giw-at-spi2-atk-2.26.2.drv': 1 dependencies couldn't be built
error: build of '/nix/store/fnrv8b63wqy3p60yrdwgvg9hcrcy2giw-at-spi2-atk-2.26.2.drv' failed
```

So it says that he got: `'0vkan52ab9vrkknnv8y4f1cspk8x7xd10qx92xk9ys71p851z2b1`
But I provided: `00akn52ab9vrkknnv8y4f1cspk8x7xd10qx92xk9ys71p851z200`
So you can change it.
