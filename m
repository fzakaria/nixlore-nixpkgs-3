From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elk: 6.3.2 -> 6.5.1
Date: Sat, 01 Dec 2018 11:49:48 +0000
Message-ID: <51225.rc238061265@nixpkgs.nixlore.dev>
In-Reply-To: <51225.rc238039135@nixpkgs.nixlore.dev>
References: <51225@nixpkgs.nixlore.dev> <51225.rc238039135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51225#discussion_r238061265
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/search/kibana.nix b/nixos/modules/services/search/kibana.nix
> @@ -149,7 +149,10 @@ in {
>        after = [ "network.target" "elasticsearch.service" ];
>        environment = { BABEL_CACHE_PATH = "${cfg.dataDir}/.babelcache.json"; };
>        serviceConfig = {
> -        ExecStart = "${cfg.package}/bin/kibana --config ${cfgFile}";
> +        ExecStart =
> +          "${cfg.package}/bin/kibana" +
> +          " --config ${cfgFile}" +
> +          " --path.data ${cfg.dataDir}";

I don't think so. What I know for sure is that kibana fails if `--path.data` is not set.
