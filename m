From: "moretea" <moretea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Introduce concept of NixOS support states
Date: Thu, 09 Mar 2017 20:27:45 +0000
Message-ID: <23590.rc105263094@nixpkgs.nixlore.dev>
In-Reply-To: <23590.rc104824078@nixpkgs.nixlore.dev>
References: <23590@nixpkgs.nixlore.dev> <23590.rc104824078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23590#discussion_r105263094
X-GitHub-Login: moretea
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

Yes indeed. Will update.
