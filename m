From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Configuration file formats for JSON, INI, YAML and TOML
Date: Mon, 27 Jul 2020 13:01:55 +0000
Message-ID: <75584.rc460872539@nixpkgs.nixlore.dev>
In-Reply-To: <75584.patch.9df69cba054c@nixpkgs.nixlore.dev>
References: <75584@nixpkgs.nixlore.dev> <75584.patch.9df69cba054c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75584#discussion_r460872539
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/generators.nix b/lib/generators.nix
> @@ -48,8 +48,9 @@ rec {
>      else if isAttrs    v then err "attrsets" v
>      # functions can’t be printed of course
>      else if isFunction v then err "functions" v
> -    # let’s not talk about floats. There is no sensible `toString` for them.
> -    else if isFloat    v then err "floats" v
> +    # Floats currently can't be converted to precise strings,
> +    # condition warning on nix version once this isn't a problem anymore

Could you cross-reference a Nix issue here?
