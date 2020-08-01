From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/iwd: add `networks` and `interfaces` option
Date: Sat, 01 Aug 2020 03:35:15 +0000
Message-ID: <75800.rc463916307@nixpkgs.nixlore.dev>
In-Reply-To: <75800.patch.517b290754f6@nixpkgs.nixlore.dev>
References: <75800@nixpkgs.nixlore.dev> <75800.patch.517b290754f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75800#discussion_r463916307
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iwd.nix b/nixos/modules/services/networking/iwd.nix
> @@ -4,16 +4,142 @@ with lib;
> [...]
> +  # Basically `types.str`, but the `check` function validates the string-length as well.
> +  fixedStringLength = min: max: mkOptionType {
> +    name = "str-with-length";
> +    description = if min == max
> +      then "string with exactly ${toString min} chars."
> +      else "string which must have at least ${toString min} and at most ${toString max} chars.";
> +    inherit (types.str) merge;
> +    check = x: isString x && stringLength x >= min && stringLength x <= max;

Since this type would be useful for many other modules, I suggest adding it to `lib/types.nix`. I'd also name it `lengthCheckedString` instead. Note that `name` should also be set to what the type variable is named when doing this.
