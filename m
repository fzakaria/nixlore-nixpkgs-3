From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Introduce concept of NixOS support states
Date: Wed, 08 Mar 2017 01:21:07 +0000
Message-ID: <23590.rc104824078@nixpkgs.nixlore.dev>
In-Reply-To: <23590.patch.23e033901618@nixpkgs.nixlore.dev>
References: <23590@nixpkgs.nixlore.dev> <23590.patch.23e033901618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23590#discussion_r104824078
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/misc/version.nix b/nixos/modules/misc/version.nix
> @@ -60,6 +61,35 @@ in
> [...]
> +      };
> +
> +      state = mkOption {
> +        readOnly = true;
> +        internal = true;
> +        type = types.nullOr (types.enum ["supported" "deprecated" "unsupported"]);
> +        default = nixosState.state;
> +        description = "Support state of this version of NixOS. Both depreciated and unsupported are considered to be unsupported.";

I think `deprecated` is supported, but perhaps you mean "both deprecated and unsupported will raise a warning."
