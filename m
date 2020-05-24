From: "puzzlewolf" <puzzlewolf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] imag: init at 0.10.0
Date: Sun, 24 May 2020 22:48:37 +0000
Message-ID: <77362.c633311999@nixpkgs.nixlore.dev>
In-Reply-To: <77362@nixpkgs.nixlore.dev>
References: <77362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77362#issuecomment-633311999
X-GitHub-Login: puzzlewolf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OfBorg-Log:
```
   Vendoring xdg-basedir v1.0.0 (/build/source/cargo-home.es6/registry/src/github.com-1ecc6299db9ec823/xdg-basedir-1.0.0) to imag-0.10.0-vendor.tar.gz/xdg-basedir
   Vendoring xml-rs v0.8.0 (/build/source/cargo-home.es6/registry/src/github.com-1ecc6299db9ec823/xml-rs-0.8.0) to imag-0.10.0-vendor.tar.gz/xml-rs
To use vendored sources, add this to your .cargo/config for this project:

installing
hash mismatch in fixed-output derivation '/nix/store/la60sfqsig6amjj59xvl47s8mdk3qm2q-imag-0.10.0-vendor.tar.gz':
  wanted: sha256:11l38wx5hi8a6gk4biqr11i05b0aa3mjphmzh6b8np9ghn0iym58
  got:    sha256:1ja1m3igjmmdbsjilmgfb3czlzlvpc6s4z4r5gsns2m807cd4kzq
cannot build derivation '/nix/store/sggs3sjxabyirwixw59kd6j1nymc3li5-imag-0.10.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/sggs3sjxabyirwixw59kd6j1nymc3li5-imag-0.10.0.drv' failed
```

I suspect this is related to the missing `Cargo.lock`. During the nix build, `cargo` pulls different versions of the dependencies than the ones used when the given `cargoSha256` was computed, resulting in a different hash for the vendored dependencies.
