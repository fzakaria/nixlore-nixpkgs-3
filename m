From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] hprotoc: fix broken build
Date: Wed, 11 Dec 2019 03:24:25 +0000
Message-ID: <75473.rc356387583@nixpkgs.nixlore.dev>
In-Reply-To: <75473.patch.f43fd567b875@nixpkgs.nixlore.dev>
References: <75473@nixpkgs.nixlore.dev> <75473.patch.f43fd567b875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75473#discussion_r356387583
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
> @@ -940,6 +940,7 @@ default-package-overrides:
>    - hp2pretty ==0.9
>    - hpack ==0.31.2
>    - hpack-dhall ==0.5.2
> +  - hprotoc ==2.4.13

See https://github.com/NixOS/nixpkgs/pull/75449#discussion_r356361205.

You'll have to create overrides for `hprotoc` versions in `configuration-common.nix` (and `protocol-buffers-descriptor_2_4_13`).

Also, please don't edit the `hackage-packages.nix` file.  This is generated automatically by peti.
