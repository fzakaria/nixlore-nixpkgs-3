From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/darkhttpd: module to enable darkhttpd
Date: Sat, 13 Oct 2018 16:03:34 +0000
Message-ID: <48036.rc224963988@nixpkgs.nixlore.dev>
In-Reply-To: <48036.patch.c876affce025@nixpkgs.nixlore.dev>
References: <48036@nixpkgs.nixlore.dev> <48036.patch.c876affce025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48036#discussion_r224963988
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/darkhttpd.nix b/nixos/modules/services/web-servers/darkhttpd.nix
> @@ -0,0 +1,77 @@
> [...]
> +      description = ''
> +        Don't identify the server type in headers or directory listings.
> +      '';
> +    };
> +
> +    extraConfig = mkOption {
> +      type = listOf str;
> +      default = [ "" ];

Is that empty string necessary, would it work if I pass `services.darkhttpd.extraConfig = [];`?
