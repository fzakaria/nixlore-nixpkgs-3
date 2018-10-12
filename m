From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib/types: enhances separatedString's description.
Date: Fri, 12 Oct 2018 03:20:06 +0000
Message-ID: <48251.rc224661500@nixpkgs.nixlore.dev>
In-Reply-To: <48251.patch.0808c7cd31aa@nixpkgs.nixlore.dev>
References: <48251@nixpkgs.nixlore.dev> <48251.patch.0808c7cd31aa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48251#discussion_r224661500
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/types.nix b/lib/types.nix
> @@ -194,7 +194,10 @@ rec {
>      # separator between the values).
>      separatedString = sep: mkOptionType rec {
>        name = "separatedString";
> -      description = "string";
> +      description = if sep == ""
> +        then "string" # for types.string.

This description is still misleading because it is the same description as `lib.types.str`, which is the preferred (non-deprecated) string type. I think the else branch can work for all cases! Should we put `\"` around the separator?
