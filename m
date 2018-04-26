From: "jflanglois" <jflanglois@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] (hitch + nixos/services/hitch): (init at 1.4.8)
Date: Thu, 26 Apr 2018 05:49:51 +0000
Message-ID: <39358.rc184276200@nixpkgs.nixlore.dev>
In-Reply-To: <39358.rc183666793@nixpkgs.nixlore.dev>
References: <39358@nixpkgs.nixlore.dev> <39358.rc183666793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39358#discussion_r184276200
X-GitHub-Login: jflanglois
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/hitch/default.nix b/nixos/modules/services/web-servers/hitch/default.nix
> @@ -0,0 +1,109 @@
> [...]
> +      preStart = ''
> +        ${pkgs.hitch}/sbin/hitch -t --config ${hitchConfig}
> +        mkdir -p ${cfg.ocspStaplingDir}
> +        chown -R hitch:hitch ${cfg.ocspStaplingDir}
> +      '';
> +      postStop = ''
> +        rm -rf ${cfg.ocspStaplingDir}
> +      '';

Done. I actually like the RuntimeDirectory/CacheDirectory route but I suppose we can start with this.
