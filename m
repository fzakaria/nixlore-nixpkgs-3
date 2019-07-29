From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] sympa: init at 6.2.52 + NixOS module
Date: Mon, 29 Jul 2019 16:49:42 +0000
Message-ID: <65397.rc308331180@nixpkgs.nixlore.dev>
In-Reply-To: <65397.rc308010931@nixpkgs.nixlore.dev>
References: <65397@nixpkgs.nixlore.dev> <65397.rc308010931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65397#discussion_r308331180
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/mail/sympa.nix b/nixos/modules/services/mail/sympa.nix
> @@ -0,0 +1,536 @@
> [...]
> +        restartTriggers = [ mainConfig ];
> +        serviceConfig = {
> +          Type = "forking";
> +          Restart = "always";
> +          ExecStart = ''${pkgs.spawn_fcgi}/bin/spawn-fcgi \
> +            -u ${user} \
> +            -g ${group} \
> +            -U nginx \

Good catch, I wrapped the whole service in `if cfg.web.server == "nginx"` instead.
