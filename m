From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ndppd module: init
Date: Sun, 25 Feb 2018 11:20:43 +0000
Message-ID: <35533.rc170449702@nixpkgs.nixlore.dev>
In-Reply-To: <35533.rc170449659@nixpkgs.nixlore.dev>
References: <35533@nixpkgs.nixlore.dev> <35533.rc170449659@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35533#discussion_r170449702
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/ndppd.nix b/nixos/modules/services/networking/ndppd.nix
> @@ -0,0 +1,45 @@
> [...]
> +      interface = mkOption {
> +        type = types.string;
> +        default = "eth1";
> +        description = "Interface which is on link-level with router.";
> +      };
> +      network = mkOption {
> +        type = types.string;
> +        default = "1111::/113";

You can use `2001:DB8::/32` here, which is reserved for documentation and never used in the internet.
