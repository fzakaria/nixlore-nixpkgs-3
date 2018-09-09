From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Non broken fetchcargo
Date: Sun, 09 Sep 2018 14:11:21 +0000
Message-ID: <46362.rc216158562@nixpkgs.nixlore.dev>
In-Reply-To: <46362.rc216136902@nixpkgs.nixlore.dev>
References: <46362@nixpkgs.nixlore.dev> <46362.rc216136902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46362#discussion_r216158562
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/rust.section.md b/doc/languages-frameworks/rust.section.md
> @@ -64,6 +65,14 @@ When the `Cargo.lock`, provided by upstream, is not in sync with the
>  added in `cargoPatches` will also be prepended to the patches in `patches` at
>  build-time.
>  
> +The `useRealVendorConfig` parameter tells cargo-vendor to include a Cargo

the right approach is to *remove* the config when it only contains crates.io. But this is a great idea indeed. I just pushed a commit which should not break any cargoSha256. It is a mass rebuild though. (it rebuilds cargo)
