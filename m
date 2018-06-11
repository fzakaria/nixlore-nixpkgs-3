From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: add some more related packages
Date: Mon, 11 Jun 2018 20:40:01 +0000
Message-ID: <41764.rc194540385@nixpkgs.nixlore.dev>
In-Reply-To: <41764.rc194486251@nixpkgs.nixlore.dev>
References: <41764@nixpkgs.nixlore.dev> <41764.rc194486251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41764#discussion_r194540385
X-GitHub-Login: oxij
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

It would, but pkgs/servers/x11/xorg/default.nix doesn't have it. grepping the repo gives the following fact: "modesetting does not have a xf86videomodesetting package as it is included in xorgserver"
