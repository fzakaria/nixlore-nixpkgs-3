From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Carnix: 0.6.1 -> 0.6.4
Date: Mon, 29 Jan 2018 10:07:09 +0000
Message-ID: <34363.rc164383012@nixpkgs.nixlore.dev>
In-Reply-To: <34363.patch.3ebcec0f5e16@nixpkgs.nixlore.dev>
References: <34363@nixpkgs.nixlore.dev> <34363.patch.3ebcec0f5e16@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34363#discussion_r164383012
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/carnix.nix b/pkgs/build-support/rust/carnix.nix
> @@ -74,9 +69,9 @@ rec {
> [...]
>    };
> -  carnix_0_6_0_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
> +  carnix_0_6_4_ = { dependencies?[], buildDependencies?[], features?[] }: buildRustCrate {
>      crateName = "carnix";
> -    version = "0.6.0";
> +    version = "0.6.4";
>      authors = [ "pe@pijul.org <pe@pijul.org>" ];
>      src = include [ "Cargo.toml" "src/main.rs" "src/cache.rs" "src/cfg.rs" "src/krate/mod.rs" "src/krate/prefetch.rs" ] ./.;

I think it should be
```
    sha256 = "0r7vk1xdfdnp4yi4fy3dmjc992ys8qr0mh8wyvwi2h2sdpm2mfbs";
```
insted of 
```
    src = ...;
 ```
