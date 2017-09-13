From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] networking.defaultMailServer.authPassFile: allow types.path
Date: Wed, 13 Sep 2017 14:18:00 +0000
Message-ID: <29298.rc138633246@nixpkgs.nixlore.dev>
In-Reply-To: <29298.rc138534797@nixpkgs.nixlore.dev>
References: <29298@nixpkgs.nixlore.dev> <29298.rc138534797@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29298#discussion_r138633246
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/programs/ssmtp.nix b/nixos/modules/programs/ssmtp.nix
> @@ -103,9 +103,9 @@ in
>        };
>  
>        authPassFile = mkOption {
> -        type = types.nullOr types.str;
> +        type = types.nullOr (types.either types.str types.path);
>          default = null;
> -        example = "/run/keys/ssmtp-authpass";
> +        example = /run/keys/ssmtp-authpass;

the `types.path` allows relative paths and does some validation to ensure that the path actually exists while evaluating the expressions.
Furthermore the configuration file accepts a file path which comes directly from the configuration if `authPassFile` is given.
