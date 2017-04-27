From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Implement aria2 service for controlling a daemon via rpc.
Date: Thu, 27 Apr 2017 12:36:16 +0000
Message-ID: <25181.rc113683864@nixpkgs.nixlore.dev>
In-Reply-To: <25181.patch.31c4498a471f@nixpkgs.nixlore.dev>
References: <25181@nixpkgs.nixlore.dev> <25181.patch.31c4498a471f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25181#discussion_r113683864
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/aria2.nix b/nixos/modules/services/networking/aria2.nix
> @@ -0,0 +1,137 @@
> [...]
> +        description = ''
> +          Set RPC secret authorization token.
> +          Read https://aria2.github.io/manual/en/html/aria2c.html#rpc-auth to know how this option value is used.
> +          '';
> +      };
> +      extraArguments = mkOption {
> +        type = types.string;
> +        example = "--rpc-secret=12345 --enable-rpc --rpc-listen-all";

`rpc-secret` already has an option and `--enable-rpc` is always added, so these should not go into `extraArguments`
