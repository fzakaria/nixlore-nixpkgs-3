From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-enter: provide temporary users before the first boot
Date: Tue, 29 Dec 2026 15:37:10 +0000
Message-ID: <608893.rc5087727597@nixpkgs.nixlore.dev>
In-Reply-To: <608893.patch.79ab6dc54557@nixpkgs.nixlore.dev>
References: <608893@nixpkgs.nixlore.dev> <608893.patch.79ab6dc54557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608893#discussion_r5087727597
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229153710.eBOY-J9as0JBhArsng6F45yci4pLSPOw61mgp-Df1uk@z>

> diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
> @@ -167,6 +171,13 @@ in
>        }
>      ];
>  
> +    warnings = lib.optional (filesOutsideEtc && userCfg.mutableUsers) ''

This warning doesn't make sense. If you have the files outside /etc you will always need to symlink them into /etc for anything to work.
