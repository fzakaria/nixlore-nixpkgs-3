From: "LEXUGE" <LEXUGE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] smartdns: init at 30
Date: Fri, 13 Mar 2020 00:24:27 +0000
Message-ID: <80931.rc391971206@nixpkgs.nixlore.dev>
In-Reply-To: <80931.rc391773049@nixpkgs.nixlore.dev>
References: <80931@nixpkgs.nixlore.dev> <80931.rc391773049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80931#discussion_r391971206
X-GitHub-Login: LEXUGE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/smartdns.nix b/nixos/modules/services/networking/smartdns.nix
> @@ -0,0 +1,61 @@
> [...]
> +      type = types.port;
> +      default = 53;
> +      description = "DNS listening port number.";
> +    };
> +
> +    settings = mkOption {
> +      type = let atom = oneOf [ str int bool ];
> +      in attrsOf (coercedTo atom toList (listOf atom));

Changed as suggested. Thanks.
