From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Mon, 10 Sep 2018 00:54:14 +0000
Message-ID: <43795.c419758629@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-419758629
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here also as a proof-of-concept a build with `--arg integer-simple true`, to show that I can build against `integer-simple` instead of `integer-gmp` to avoid the dependency on the LGPL `libgmp`:
[aura-static-no-libgmp-x86_64.zip](https://github.com/NixOS/nixpkgs/files/2364828/aura-static-no-libgmp-x86_64.zip)

This was built against [this master commit](https://github.com/nh2/static-haskell-nix/blob/7ad63b1ab4168e4a97396dddfe59a11a5e3c6f43/survey/default.nix) and shaves off another 300 KB:

```
9.1M	/nix/store/lkqk56qw2vsvkl97f0n01937dyxai840-aura-2.0.0/bin/aura
```
