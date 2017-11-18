From: "ravloony" <ravloony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] staytus, staytus-module: init at 2017-11-08
Date: Sat, 18 Nov 2017 20:54:28 +0000
Message-ID: <31475.rc151846981@nixpkgs.nixlore.dev>
In-Reply-To: <31475.rc150884185@nixpkgs.nixlore.dev>
References: <31475@nixpkgs.nixlore.dev> <31475.rc150884185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31475#discussion_r151846981
X-GitHub-Login: ravloony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/staytus.nix b/nixos/modules/services/monitoring/staytus.nix
> @@ -0,0 +1,370 @@
> [...]
> +        description = "SMTP port";
> +      };
> +
> +      smtpPassword = mkOption {
> +        type = types.str;
> +        default = "";
> +        description = "SMTP user password";
> +      };

I think it might be possible to use unix socket authentication to reset the password to something random every time the service is started.

So the staytus user would connect to mysql via unix socket (along the lines of this: https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/services/databases/mysql.nix#L368), then add an identification using a password that is auto generated, which is then set in an env var, and picked up by rails.

On the face of it, it seems possible, so I'll have a closer look next week.
