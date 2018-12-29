From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/modules/networking/wg-quick Add wg-quick options support
Date: Sat, 29 Dec 2018 23:28:31 +0000
Message-ID: <53043.rc244518925@nixpkgs.nixlore.dev>
In-Reply-To: <53043.patch.abf60791e2bd@nixpkgs.nixlore.dev>
References: <53043@nixpkgs.nixlore.dev> <53043.patch.abf60791e2bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53043#discussion_r244518925
X-GitHub-Login: eadwu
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

Should this use `networking.nameservers`?
