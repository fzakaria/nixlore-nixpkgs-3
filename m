From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: mark broken packages for 20.03
Date: Wed, 15 Apr 2020 22:37:51 +0000
Message-ID: <85331.rc409174678@nixpkgs.nixlore.dev>
In-Reply-To: <85331.patch.48c5aaa2fcde@nixpkgs.nixlore.dev>
References: <85331@nixpkgs.nixlore.dev> <85331.patch.48c5aaa2fcde@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85331#discussion_r409174678
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/cargo-download/default.nix b/pkgs/tools/package-management/cargo-download/default.nix
> @@ -1,14 +1,19 @@
> [...]
>    inherit lib buildPlatform buildRustCrate buildRustCrateHelpers fetchgit;
>    cratesIO = import ./crates-io.nix { inherit lib buildRustCrate buildRustCrateHelpers; };
>  }).cargo_download {}).override {
>    crateOverrides = defaultCrateOverrides // {
>      cargo-download = attrs: {
>        buildInputs = lib.optional stdenv.isDarwin
>          darwin.apple_sdk.frameworks.Security;
> +      broken = true;

```suggestion
```
