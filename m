From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP] Rust platform improvements
Date: Sat, 20 Jan 2018 15:32:05 +0000
Message-ID: <34034.rc162785311@nixpkgs.nixlore.dev>
In-Reply-To: <34034.rc162549466@nixpkgs.nixlore.dev>
References: <34034@nixpkgs.nixlore.dev> <34034.rc162549466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34034#discussion_r162785311
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
> @@ -48,14 +48,7 @@ in stdenv.mkDerivation (args // {
> [...]
> -    cat >.cargo/config <<-EOF
> -      [source.crates-io]
> -      registry = 'https://github.com/rust-lang/crates.io-index'
> -      replace-with = 'vendored-sources'
> -
> -      [source.vendored-sources]
> -      directory = '$(pwd)/$cargoDepsCopy'
> -    EOF

The current stdout output for cargo-vendor 0.13 on alacritty is:
```
To use vendored sources, add this to your .cargo/config for this project:

    [source.crates-io]
    replace-with = "vendored-sources"
    
    [source."https://github.com/jwilm/libfontconfig"]
    git = "https://github.com/jwilm/libfontconfig"
    branch = "updated-2017-10-8"
    replace-with = "vendored-sources"
    
    [source."https://github.com/jwilm/rust-fontconfig"]
    git = "https://github.com/jwilm/rust-fontconfig"
    branch = "updated-2017-10-8"
    replace-with = "vendored-sources"
    
    [source.vendored-sources]
    directory = "/home/zimbatm/go/src/github.com/jwilm/alacritty/vendor"
```

I remember submitting a PR to send the comment on stderr and remove the indent as well, not sure why it was reverted.
