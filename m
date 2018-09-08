From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Non broken fetchcargo
Date: Sat, 08 Sep 2018 19:05:30 +0000
Message-ID: <46362.rc216138350@nixpkgs.nixlore.dev>
In-Reply-To: <46362.rc216136902@nixpkgs.nixlore.dev>
References: <46362@nixpkgs.nixlore.dev> <46362.rc216136902@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46362#discussion_r216138350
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

The incompatibility is: this changes the expected `cargoSha256`. So two approaches:
* we use the new scheme forcibly from now on and break every current hash
* or we deprecate the old behavior, let say one nixos release for people to switch to the new behavior, and then remove the old behavior.
This PR implements the second approach.
I agree about the warning.
