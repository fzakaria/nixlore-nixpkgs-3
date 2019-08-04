From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: do not run anything as root
Date: Sun, 04 Aug 2019 22:23:08 +0000
Message-ID: <56255.rc310406242@nixpkgs.nixlore.dev>
In-Reply-To: <56255.patch.2a413da57efc@nixpkgs.nixlore.dev>
References: <56255@nixpkgs.nixlore.dev> <56255.patch.2a413da57efc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56255#discussion_r310406242
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -632,22 +627,35 @@ in
> [...]
>        stopIfChanged = false;
> -      preStart =
> -        ''
> +      preStart = ''
>          ${cfg.preStart}
> -        ${cfg.package}/bin/nginx -c ${configFile} -p ${cfg.stateDir} -t
> -        '';
> +        ${cfg.package}/bin/nginx -c '${configFile}' -p '${cfg.stateDir}' -t

```suggestion
        ${cfg.package}/bin/nginx -c ${lib.escapeShellArg configFile} -p ${lib.escapeShellArg cfg.stateDir}' -t
```
