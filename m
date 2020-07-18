From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/iwd: add `networks` and `interfaces` option
Date: Sat, 18 Jul 2020 15:14:26 +0000
Message-ID: <75800.rc456799172@nixpkgs.nixlore.dev>
In-Reply-To: <75800.rc379348994@nixpkgs.nixlore.dev>
References: <75800@nixpkgs.nixlore.dev> <75800.rc379348994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75800#discussion_r456799172
X-GitHub-Login: Ma27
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

@dtzWill do you have an idea how to integration-test wifi connectivity? Or would it be sufficient from your PoV to check if the `known-networks` cmd detects the declaratively specified networks?

(the full integration-test may be helpful to test my additional patch btw since this testing it against new `iwd` versions always takes some time).
