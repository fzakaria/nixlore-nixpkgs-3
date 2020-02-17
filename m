From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/iwd: add `networks` and `interfaces` option
Date: Mon, 17 Feb 2020 11:27:30 +0000
Message-ID: <75800.rc380128114@nixpkgs.nixlore.dev>
In-Reply-To: <75800.rc379348994@nixpkgs.nixlore.dev>
References: <75800@nixpkgs.nixlore.dev> <75800.rc379348994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75800#discussion_r380128114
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

Do you have a good suggestion how to test wireless stuff in a VM test? Otherwise I'm currently not sure how to implement this :/
