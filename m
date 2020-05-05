From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nextdns: init at 1.7.0
Date: Tue, 05 May 2020 17:19:32 +0000
Message-ID: <84073.rc420277053@nixpkgs.nixlore.dev>
In-Reply-To: <84073.patch.81034b583c44@nixpkgs.nixlore.dev>
References: <84073@nixpkgs.nixlore.dev> <84073.patch.81034b583c44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84073#discussion_r420277053
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nextdns.nix b/nixos/modules/services/networking/nextdns.nix
> @@ -0,0 +1,41 @@
> [...]
> +      enable = mkOption {
> +        type = types.bool;
> +        default = false;
> +        description = "Whether or not to enable the NextDNS DNS/53 to DoH Proxy service.";
> +      };
> +      arguments = mkOption {
> +        type = types.separatedString " ";
> +        example = "-config 10.0.3.0/24=abcdef";

I suggest making this a `types.listOf types.str` instead, then you can use `lib.escapeShellArgs` in the `ExecStart` below not have to worry about shell escaping
