From: "vitiral" <vitiral@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: question(newbie): how do I set an environment variable in nix-shell for rust packages?
Date: Thu, 08 Mar 2018 17:36:02 +0000
Message-ID: <36542.c371563019@nixpkgs.nixlore.dev>
In-Reply-To: <36542@nixpkgs.nixlore.dev>
References: <36542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36542#issuecomment-371563019
X-GitHub-Login: vitiral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

when I just add `LIBRARY_PATH` as a variable in the override I get

```
error: anonymous function at /nix/store/{hash}/nixos/pkgs/build-support/rust/build-rust-crate.nix:331:30 
called with unexpected argument ‘LIBRARY_PATH’, at /nix/store/{hash}/nixos/lib/customisation.nix:74:12
```

when I add it in the `novault {LIBRARY_PATH="foo";}` function argument it seems to be ignored
