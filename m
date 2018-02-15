From: "qknight" <qknight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix error handling and return code
Date: Thu, 15 Feb 2018 19:52:55 +0000
Message-ID: <35017.rc168589560@nixpkgs.nixlore.dev>
In-Reply-To: <35017.patch.f4b907ffdca7@nixpkgs.nixlore.dev>
References: <35017@nixpkgs.nixlore.dev> <35017.patch.f4b907ffdca7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35017#discussion_r168589560
X-GitHub-Login: qknight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/fetchgit/nix-prefetch-git b/pkgs/build-support/fetchgit/nix-prefetch-git
> @@ -208,11 +208,12 @@ clone(){
> [...]
>  
>      # Download data from the repository.
> -    checkout_ref "$hash" "$ref" ||
> -    checkout_hash "$hash" "$ref" || (
> -        echo 1>&2 "Unable to checkout $hash$ref from $url."
> -        exit 1
> -    )
> +    exit_status=$(checkout_ref "$hash" "$ref" || checkout_hash "$hash" "$ref")

i'm not sure if this is the proper solution but it seems to work. can someone confirm this is correct code?
