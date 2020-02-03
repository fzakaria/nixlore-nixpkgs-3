From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Add `types.secretPath`
Date: Mon, 03 Feb 2020 07:04:53 +0000
Message-ID: <78640.rc373946544@nixpkgs.nixlore.dev>
In-Reply-To: <78640.patch.30ad4eea5bff@nixpkgs.nixlore.dev>
References: <78640@nixpkgs.nixlore.dev> <78640.patch.30ad4eea5bff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78640#discussion_r373946544
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -678,4 +678,36 @@ rec {
> [...]
> +    # resulting string is only used as a derivation name
> +    builtins.unsafeDiscardStringContext
> +    # Strip all leading "."
> +    (x: builtins.elemAt (builtins.match "\\.*(.*)" x) 0)
> +    # Split out all invalid characters
> +    # https://github.com/NixOS/nix/blob/2.3.2/src/libstore/store-api.cc#L85-L112
> +    # https://github.com/NixOS/nix/blob/2242be83c61788b9c0736a92bb0b5c7bbfc40803/nix-rust/src/store/path.rs#L100-L125
> +    (builtins.split "[^[:alnum:]+-._?=]+")

huh, these becomes a _pattern_ https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/kernel/make-initrd.nix#L24
