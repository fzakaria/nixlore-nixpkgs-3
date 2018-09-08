From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Non broken fetchcargo
Date: Sat, 08 Sep 2018 20:59:40 +0000
Message-ID: <46362.rc216140639@nixpkgs.nixlore.dev>
In-Reply-To: <46362.rc216136902@nixpkgs.nixlore.dev>
References: <46362@nixpkgs.nixlore.dev> <46362.rc216136902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46362#discussion_r216140639
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -64,6 +65,14 @@ When the `Cargo.lock`, provided by upstream, is not in sync with the
>  added in `cargoPatches` will also be prepended to the patches in `patches` at
>  build-time.
>  
> +The `useRealVendorConfig` parameter tells cargo-vendor to include a Cargo

So you would not just add this:

 ```
  [source.crates-io]
  registry = 'https://github.com/rust-lang/crates.io-index'
  replace-with = 'vendored-sources'
  [source.vendored-sources]
  directory = '$(pwd)/$cargoDepsCopy'
```

to keep the checksum of existing packages in tact and then append the new content as required by the Cargo.toml?
