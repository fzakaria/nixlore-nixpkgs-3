From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nginx: expose generated config and allow nginx reloads
Date: Sun, 18 Aug 2019 21:30:49 +0000
Message-ID: <57429.rc315003222@nixpkgs.nixlore.dev>
In-Reply-To: <57429.rc315002783@nixpkgs.nixlore.dev>
References: <57429@nixpkgs.nixlore.dev> <57429.rc315002783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57429#discussion_r315003222
X-GitHub-Login: danbst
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

ohhh, the original commit actually called that right https://github.com/NixOS/nixpkgs/pull/57429/commits/8b036d54acd898c3ac2bd8b8ad734c83ff6f8179#diff-795fa65a7c41a479084de826e4e2e65cR460

It just people suggested that `exposeConfig` isn't a good name and it should actually be `enableReload`

Actually, I'd like to write that file in some other place, but only `/etc` has atomic replaces in NixOS. I don't want to move `nginx.conf` to runtime dir, as I'd like to have post-mortem (after nginx doesn't start) config checks.
