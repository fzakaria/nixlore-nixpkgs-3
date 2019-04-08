From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] linux: kernel: Add linux-ck for 4.14, 4.19 and 5.0
Date: Mon, 08 Apr 2019 16:26:34 +0000
Message-ID: <59105.rc273133027@nixpkgs.nixlore.dev>
In-Reply-To: <59105.rc272981784@nixpkgs.nixlore.dev>
References: <59105@nixpkgs.nixlore.dev> <59105.rc272981784@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59105#discussion_r273133027
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/kernel/patches.nix b/pkgs/os-specific/linux/kernel/patches.nix
> @@ -57,4 +57,62 @@ rec {
> [...]
> +
> +      unpackPhase = "true";
> +      installPhase = ''
> +        unxz -c $src > $out
> +      '';
> +    };
> +  in rec {
> +    patch = unpackedPatch;

Hmm, I don't think the author keep these patches in sync for very long.
So we might only be able to do patches for the latest, or fetch from places that have corrected the patch so it can apply.
