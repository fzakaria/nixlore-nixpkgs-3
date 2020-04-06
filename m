From: "Emantor" <Emantor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goreleaser: init at 0.132.0
Date: Mon, 06 Apr 2020 18:44:40 +0000
Message-ID: <82986.c609970237@nixpkgs.nixlore.dev>
In-Reply-To: <82986@nixpkgs.nixlore.dev>
References: <82986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82986#issuecomment-609970237
X-GitHub-Login: Emantor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I get a hash-mismatch when trying to build:
```
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/phoenix/.cache/nixpkgs-review/pr-82986/build.nix
hash mismatch in fixed-output derivation '/nix/store/283lphykg26296pavr96gyvsm5y038lf-goreleaser-0.129.0-go-modules':
  wanted: sha256:0hlfwayhcsiknmzirv38bw9xhr2rlb34fmwx5k6yy1bz72n4hw4p
  got:    sha256:07lgw43qkmm639s6q37ipl5628bdxi9wpgf7gzwyq9xvp4f7v8g5
cannot build derivation '/nix/store/kbqngvsfax2w3r5ifpj4ki8d81wqxaxq-goreleaser-0.129.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7blnypk8aw5r7yw22q3g5kgxi0wr59zx-env.drv': 1 dependencies couldn't be built
[1 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/7blnypk8aw5r7yw22q3g5kgxi0wr59zx-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/82986
1 package failed to build:
goreleaser
```
