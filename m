From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nginx: expose generated config and allow nginx reloads
Date: Sun, 18 Aug 2019 21:18:23 +0000
Message-ID: <57429.rc315002783@nixpkgs.nixlore.dev>
In-Reply-To: <57429.patch.e6ff7089dabe@nixpkgs.nixlore.dev>
References: <57429@nixpkgs.nixlore.dev> <57429.patch.e6ff7089dabe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57429#discussion_r315002783
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -638,17 +652,34 @@ in
> [...]
>          ExecReload = "${pkgs.coreutils}/bin/kill -HUP $MAINPID";
>          Restart = "always";
>          RestartSec = "10s";
>          StartLimitInterval = "1min";
>        };
>      };
>  
> +    environment.etc."nginx/nginx.conf" = mkIf cfg.enableReload {

Hm, why is this only enabled if `enableReload` is `true`? Apart from that, I do have mixed feelings about exposing the config in `/etc`, because I do not want other applications to make certain assumptions about files `/etc` and generally want to keep as much things out of global paths to ensure they don't behave differently in a Nix build sandbox. That said, I can still `mkForce` it to an empty attrset, but maybe adding `exposeConfigFile` with a default of `false` might be a good idea? Maybe depends on how many users want it to occur in `/etc` versus how many do not want that behaviour.
