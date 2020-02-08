From: "tokudan" <tokudan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rngd: Start early during boot and encrypted swap entropy fix
Date: Sat, 08 Feb 2020 11:31:05 +0000
Message-ID: <71302.rc376704728@nixpkgs.nixlore.dev>
In-Reply-To: <71302.rc376547260@nixpkgs.nixlore.dev>
References: <71302@nixpkgs.nixlore.dev> <71302.rc376547260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71302#discussion_r376704728
X-GitHub-Login: tokudan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/swap.nix b/nixos/modules/config/swap.nix
> @@ -185,6 +185,7 @@ in
>            { description = "Initialisation of swap device ${sw.device}";
>              wantedBy = [ "${realDevice'}.swap" ];
>              before = [ "${realDevice'}.swap" ];
> +            after = mkIf (config.security.rngd.enable && sw.randomEncryption.enable) [ "rngd.service" ];

Added some more comments to my commits
