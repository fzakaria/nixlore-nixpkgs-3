From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/iwd: add `networks` and `interfaces` option
Date: Fri, 14 Feb 2020 10:12:14 +0000
Message-ID: <75800.rc379348994@nixpkgs.nixlore.dev>
In-Reply-To: <75800.patch.517b290754f6@nixpkgs.nixlore.dev>
References: <75800@nixpkgs.nixlore.dev> <75800.patch.517b290754f6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75800#discussion_r379348994
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/iwd.nix b/nixos/modules/services/networking/iwd.nix
> @@ -4,16 +4,141 @@ with lib;
> [...]
> +  fixedStringLength = min: max: mkOptionType {
> +    name = "str-with-length";
> +    description = if min == max
> +      then "string with exactly ${toString min} chars."
> +      else "string which must have at least ${toString min} and at most ${toString max} chars.";
> +    inherit (types.str) merge;
> +    check = x: isString x && stringLength x >= min && stringLength x <= max;
> +  };

Wishlist: some sort of test to ensure this all works as expected--at least to catch complete breakage.  Are these details re:knownnetworks population something likely to stay the same? I suspect so, but interested if anyone has better information on this.
