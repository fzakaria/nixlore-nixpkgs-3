From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RFC/RDY] make l2tp work with Strongswan
Date: Tue, 31 Oct 2017 02:40:30 +0000
Message-ID: <31019.rc147883818@nixpkgs.nixlore.dev>
In-Reply-To: <31019.patch.fe4f4de1c927@nixpkgs.nixlore.dev>
References: <31019@nixpkgs.nixlore.dev> <31019.patch.fe4f4de1c927@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31019#discussion_r147883818
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/strongswan.nix b/nixos/modules/services/networking/strongswan.nix
> @@ -114,15 +114,33 @@ in
> [...]
>    };
>  
> -  config = with cfg; mkIf enable {
> +
> +  config = with cfg;
> +  let
> +    # would like to add some path when network manager is enabled
> +    secrets2 = cfg.secrets ++ [ "toto" ];

here in principle it should add conditionnally lib.optional networkmanager_l2tp "/etc/ipsec.d/*.secrets" but whatever I do it never makes it into secret2. For instance here 'toto' is not written to the file. I suspect cfg.secrets to partially support the ++ operator (like it discards its content). The PR should not be merged as long as this is not fixed.
