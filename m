From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustCrate: add support for renaming crates
Date: Wed, 02 Oct 2019 05:57:45 +0000
Message-ID: <68296.c537348077@nixpkgs.nixlore.dev>
In-Reply-To: <68296@nixpkgs.nixlore.dev>
References: <68296@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68296#issuecomment-537348077
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For example:
> 
> ```toml
> a = { version = "0.1", package = "libc" }
> b = { version = "0.2", package = "libc" }
> ```
> 
> We cannot even provide a proper `crateRenames` in this case.

Good find!

`rustc` extern flags:

```
--extern a=/home/daniel/rename-test/target/debug/deps/liblibc-da86144831204d21.rlib --extern b=/home/daniel/rename-test/target/debug/deps/liblibc-a4b0875e7e16a993.rlib
```

So, I guess `crateRenames` needs to be keyed on the version besides the crate name. Another problem is that upstream tools may not even create valid Nix. E.g. `crate2nix` (@kolloch):

```
        dependencies = {
          "libc" = {
            packageId = "libc 0.1.12 (registry+https://github.com/rust-lang/crates.io-index)";
            rename = "b";
          };
          "libc" = {
            packageId = "libc 0.2.62 (registry+https://github.com/rust-lang/crates.io-index)";
            rename = "b";
          };
        };
```
