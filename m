From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add some more related packages
Date: Tue, 12 Jun 2018 07:11:07 +0000
Message-ID: <41764.rc194634359@nixpkgs.nixlore.dev>
In-Reply-To: <41764.rc194486251@nixpkgs.nixlore.dev>
References: <41764@nixpkgs.nixlore.dev> <41764.rc194486251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41764#discussion_r194634359
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
> @@ -244,6 +244,14 @@ in
> [...]
>            "nv" "nvidia" "nvidiaLegacy340" "nvidiaLegacy304"
>          ];
> +        # TODO(@oxij): think how to easily add the rest, like those nvidia things
> +        relatedPackages = concatLists
> +          (mapAttrsToList (n: v:
> +            optional (hasPrefix "xf86video" n) {
> +              name = removePrefix "xf86video" n;
> +              prefix = "[pkgs.xf86video]";

I meant general format: `[pkgs.xf86video]nouveau`, say. I am trying to check if square brackets are intentional and what is their intent.
