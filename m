From: "sjmackenzie" <sjmackenzie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Carnix: 0.7.2 -> 0.8.10
Date: Thu, 25 Oct 2018 18:05:58 +0000
Message-ID: <40587.c433150246@nixpkgs.nixlore.dev>
In-Reply-To: <40587@nixpkgs.nixlore.dev>
References: <40587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40587#issuecomment-433150246
X-GitHub-Login: sjmackenzie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The carnix 0.8.10 executable is generating code without panicking, but the generated code seems to be incorrect.
```
[nix-shell:~/dev/fractalide/rust-cardano]$ carnix build
    Updating registry `https://github.com/rust-lang/crates.io-index`
error: undefined variable 'buildRustCrateHelpers' at /home/stewart/dev/fractalide/rust-cardano/Cargo.nix:3:6
```
```
$ carnix generate-nix
Prefetching cardano-0.1.0
nix-prefetch-url returned:
error: unable to download 'https://crates.io/api/v1/crates/cardano/0.1.0/download': HTTP error 404
```

EDIT: after reading a comment in this thread: https://nest.pijul.com/pmeunier/carnix/discussions/15#46dd7fb6-3a19-4a51-9f0a-382a47fbab48
the correct way to generate Cargo.nix is by running `carnix generate-nix --src ./.`
and I was forgetting to pass in the `-I nixpkgs=/path/to/nixpkgs/that/contains/carnix-0.8.10`

At least `carnix run -I nixpkgs=/path/to/nixpkgs/that/contains/carnix-0.8.10` works well!
