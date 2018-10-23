From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: add custom options
Date: Tue, 23 Oct 2018 13:50:56 +0000
Message-ID: <48875.rc227399919@nixpkgs.nixlore.dev>
In-Reply-To: <48875.rc227378210@nixpkgs.nixlore.dev>
References: <48875@nixpkgs.nixlore.dev> <48875.rc227378210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48875#discussion_r227399919
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -341,6 +341,44 @@ in
> [...]
> +          test -d ${cfg.stateDir}/logs || mkdir -m 750 -p ${cfg.stateDir}/logs
> +          test `stat -c %a ${cfg.stateDir}` = "750" || chmod 750 ${cfg.stateDir}
> +          test `stat -c %a ${cfg.stateDir}/logs` = "750" || chmod 750 ${cfg.stateDir}/logs
> +          chown -R ${cfg.user}:${cfg.group} ${cfg.stateDir}
> +        '';
> +        description = "
> +          Shell commands executed before the service's nginx is started.
> +        ";

How does the `preStart` option help you here? You would still run into the same permission problem.
