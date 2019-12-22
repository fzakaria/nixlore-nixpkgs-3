From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/awstats: refactor module
Date: Sun, 22 Dec 2019 00:49:09 +0000
Message-ID: <73959.rc360675331@nixpkgs.nixlore.dev>
In-Reply-To: <73959.patch.dade94cdb995@nixpkgs.nixlore.dev>
References: <73959@nixpkgs.nixlore.dev> <73959.patch.dade94cdb995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73959#discussion_r360675331
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/logging/awstats.nix b/nixos/modules/services/logging/awstats.nix
> @@ -42,75 +129,129 @@ in
> [...]
> +          };
> +          "${opts.webService.urlPrefix}/icons/" = {
> +            alias = "${package.out}/wwwroot/icon/";
> +          };
> +          "${opts.webService.urlPrefix}/" = {
> +            alias = "${cfg.dataDir}/${name}/";
> +            extraConfig = ''
> +              autoindex on;

@aristaeus optional suggestion, but it looks like you might want to direct users to `awstats.${name}.html` instead of a directory listing here.
