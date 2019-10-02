From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `buildRustCrate` cannot handle dependency to two version of the same named crates
Date: Wed, 02 Oct 2019 20:02:36 +0000
Message-ID: <70270.c537656348@nixpkgs.nixlore.dev>
In-Reply-To: <70270@nixpkgs.nixlore.dev>
References: <70270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70270#issuecomment-537656348
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I prefer using a set in dependencies like this
```nix
buildRustCrate {
  # ...
  dependencies = {
    a = libc_0_1_12;
    b = libc_0_2_62;
  };
}
```

Well, this seems to break lots of things. And looks different with the nix-like dependencies `buildInputs = [ ... ]`.

If we stick on list type dependencies. Then I think package id is enough to identify a crate well. That is,
```nix
{
  crateRenames = {
    "libc 0.1.12 (registry+https://github.com/rust-lang/crates.io-index)" = "a";
    "libc 0.2.62 (registry+https://github.com/rust-lang/crates.io-index)" = "b";
  };
}
```
I'm not sure if we can only use crate name and version here. And to be honest, it still looks weird to me since it should be semantically `"a" = "libc 0.1.12 ..."` but get reversed.
