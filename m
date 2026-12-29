From: "r-vdp" <r-vdp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-enter: provide temporary users before the first boot
Date: Tue, 29 Dec 2026 15:43:03 +0000
Message-ID: <608893.rc5087789229@nixpkgs.nixlore.dev>
In-Reply-To: <608893.rc5087727597@nixpkgs.nixlore.dev>
References: <608893@nixpkgs.nixlore.dev> <608893.rc5087727597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608893#discussion_r5087789229
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229154303.Adr5p3bIQFg2FqZDslT9TbBfqqxsWSx9ci90XdfXcok@z>

> diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
> @@ -167,6 +171,13 @@ in
>        }
>      ];
>  
> +    warnings = lib.optional (filesOutsideEtc && userCfg.mutableUsers) ''

Yes, but the point is that all the imperative tools to modify users, either don't write through symlinks but replace them instead, or give an error when trying to write to a symlink. So this combination is not workable in practice.
