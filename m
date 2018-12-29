From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/networking/wg-quick Add wg-quick options support
Date: Sat, 29 Dec 2018 23:29:57 +0000
Message-ID: <53043.rc244519011@nixpkgs.nixlore.dev>
In-Reply-To: <53043.rc244518925@nixpkgs.nixlore.dev>
References: <53043@nixpkgs.nixlore.dev> <53043.rc244518925@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53043#discussion_r244519011
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/wg-quick.nix b/nixos/modules/services/networking/wg-quick.nix
> @@ -0,0 +1,309 @@
> [...]
> +      address = mkOption {
> +        example = [ "192.168.2.1/24" ];
> +        default = [];
> +        type = with types; listOf str;
> +        description = "The IP addresses of the interface.";
> +      };
> +
> +      dns = mkOption {

No because wg-quick overrides everything by design and only while the VPN tunnel is up.
This ensures that users don't leak dns queries
