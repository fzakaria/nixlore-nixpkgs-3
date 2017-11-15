From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/48] Reintroducing mkRustCrate
Date: Wed, 15 Nov 2017 21:06:18 +0000
Message-ID: <31150.rc151251341@nixpkgs.nixlore.dev>
In-Reply-To: <31150.patch.fc84be39c6b1@nixpkgs.nixlore.dev>
References: <31150@nixpkgs.nixlore.dev> <31150.patch.fc84be39c6b1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31150#discussion_r151251341
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/carnix.nix b/pkgs/build-support/rust/carnix.nix
> @@ -0,0 +1,537 @@
> [...]
> +# Starts with functions that output crates, and then calls them with
> +# the proper dependencies computed from the carnix's own Cargo.lock.
> +
> +{ pkgs, ... }:
> +with pkgs;
> +let release = true;
> +    verbose = true;
> +    aho_corasick_0_6_3_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {

Could the arguments and inherit stuff be wrapped up into a helper function to reduce duplication here, and release-ness made dynamic? For example:
```nix
let verbose = true;
    build = { ... } @ args: { dependencies ? [], buildDependencies ? [], features ? [], release ? true }:
               buildRustCrate (args // { inherit dependencies buildDependencies features release verbose; });
    aho_corasick_0_6_3_ = build { crateName = "aho-corasick"; etc };
```
