From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rngd: Start early during boot and encrypted swap entropy fix
Date: Fri, 07 Feb 2020 18:45:34 +0000
Message-ID: <71302.rc376547260@nixpkgs.nixlore.dev>
In-Reply-To: <71302.patch.1ac86e14c746@nixpkgs.nixlore.dev>
References: <71302@nixpkgs.nixlore.dev> <71302.patch.1ac86e14c746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71302#discussion_r376547260
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
> @@ -185,6 +185,7 @@ in
>            { description = "Initialisation of swap device ${sw.device}";
>              wantedBy = [ "${realDevice'}.swap" ];
>              before = [ "${realDevice'}.swap" ];
> +            after = mkIf (config.security.rngd.enable && sw.randomEncryption.enable) [ "rngd.service" ];

I think a comment mentioning the entropy starvation here would also be helpful.
