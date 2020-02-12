From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] firefox: 72.0.3 -> 73.0
Date: Wed, 12 Feb 2020 16:31:31 +0000
Message-ID: <79786.c585292629@nixpkgs.nixlore.dev>
In-Reply-To: <79786@nixpkgs.nixlore.dev>
References: <79786@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79786#issuecomment-585292629
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This broke for me:
>
> ```
> building '/nix/store/h35i43fbbrabscbicnqd0idlnjpwbbla-rust-cbindgen-0.13.1-vendor.drv'...
> unpacking sources
> unpacking source archive /nix/store/gdb2p0a6hzsfha5ldmzqq132dvq5ipxs-source
> source root is source
> patching sources
> installing
>     Updating crates.io index
> error: failed to sync
> 
> Caused by:
>   failed to load pkg lockfile
> 
> Caused by:
>   failed to fetch `https://github.com/rust-lang/crates.io-index`
> 
> Caused by:
>   invalid version 3 on git_proxy_options; class=Invalid (3)
> Traceback (most recent call last):
>   File "/nix/store/nsy69si6h3raghb7n3pw7kfh9skvw6v3-cargo-vendor-normalise/bin/.cargo-vendor-normalise-wrapped", line 42, in <module>
>     main()
>   File "/nix/store/nsy69si6h3raghb7n3pw7kfh9skvw6v3-cargo-vendor-normalise/bin/.cargo-vendor-normalise-wrapped", line 17, in main
>     assert list(data.keys()) == ["source"]
> AssertionError
> builder for '/nix/store/h35i43fbbrabscbicnqd0idlnjpwbbla-rust-cbindgen-0.13.1-vendor.drv' failed with exit code 1
> error: build of '/nix/store/h35i43fbbrabscbicnqd0idlnjpwbbla-rust-cbindgen-0.13.1-vendor.drv' failed
> ```
Yeah, look at #79930, I had that path still cached locally from before the last staging merge thus not realizing this until it hit master :/
