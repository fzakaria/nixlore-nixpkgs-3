From: "ravloony" <ravloony@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [WIP] staytus, staytus-module: init at 2017-11-08
Date: Tue, 14 Nov 2017 16:30:47 +0000
Message-ID: <31475.rc150887143@nixpkgs.nixlore.dev>
In-Reply-To: <31475.rc150879220@nixpkgs.nixlore.dev>
References: <31475@nixpkgs.nixlore.dev> <31475.rc150879220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31475#discussion_r150887143
X-GitHub-Login: ravloony
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/staytus.nix b/nixos/modules/services/monitoring/staytus.nix
> @@ -0,0 +1,370 @@
> [...]
> +      wantedBy = [ "multi-user.target" ];
> +      environment = staytusEnv;
> +
> +      path = with pkgs; [
> +        config.services.mysql.package
> +      ];
> +      preStart = ''
> +        export HOME=$TMP

Ok, makes sense. Maybe it is not needed anyway. I'll see if it can simply be removed.
