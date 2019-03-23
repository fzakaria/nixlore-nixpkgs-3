From: "TomSmeets" <TomSmeets@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: use nginxfmt and gixy
Date: Sat, 23 Mar 2019 10:02:52 +0000
Message-ID: <57979.rc268389346@nixpkgs.nixlore.dev>
In-Reply-To: <57979.patch.59fac1a6d7e1@nixpkgs.nixlore.dev>
References: <57979@nixpkgs.nixlore.dev> <57979.patch.59fac1a6d7e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57979#discussion_r268389346
X-GitHub-Login: TomSmeets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-servers/nginx/default.nix b/nixos/modules/services/web-servers/nginx/default.nix
> @@ -44,19 +44,7 @@ let
> [...]
> -  '';
> -
> -  configFile = pkgs.runCommand "nginx.conf" {} (''
> -    awk -f ${awkFormat} ${pre-configFile} | sed '/^\s*$/d' > $out
> -  '');
> -
> -  pre-configFile = pkgs.writeText "pre-nginx.conf" ''
> +  configFile = pkgs.writeNginxConfig "nginx.conf" ''

`writeNginxConfig` is not in `pkgs` but in `pkgs.writers`

```suggestion
  configFile = pkgs.writers.writeNginxConfig "nginx.conf" ''
```
