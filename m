From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Recommend buildGoPackage instead of buildGoModule in the nixpkgs manual
Date: Thu, 07 May 2020 09:24:29 +0000
Message-ID: <84826.c625137954@nixpkgs.nixlore.dev>
In-Reply-To: <84826@nixpkgs.nixlore.dev>
References: <84826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/84826#issuecomment-625137954
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Another datatpoint. I actually think `buildRustPackage` is buggy in its current form. `cargo-vendor` doesn't seem to be byte-reproducible.  Every time I build our work project from scratch on a new machine there is a 50/50 chance I get this error and need to update the `cargoSha256`:

```
hash mismatch in fixed-output derivation '/nix/store/4g6fjwn2pdfdrlqq7f93gqgqngj8dnxg-cryptobox-c-2019-10-22-vendor.tar.gz':
  wanted: sha256:0m85c49hvvxxv7jdipfcaydy4n8iw4h6myzv63v7qc0fxnp1vfm8
  got:    sha256:1v9930zaznnig9kmpy9dinc6hmgwljbp4lpa6wi0h4qd210q35fz

```

This seems really bad to me; as fixed-output derivations that are not byte-reproducible will lead to very bad bugs. 

How is this never an issue on nixpkgs? because we never purge the cache?

Maybe we should try building all the `buildRustPackage` packages in nixpkgs from scratch and see if they have a similar bug?
