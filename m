From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/loki: add module and test
Date: Fri, 28 Jun 2019 14:55:04 +0000
Message-ID: <63877.rc298629437@nixpkgs.nixlore.dev>
In-Reply-To: <63877.rc298411792@nixpkgs.nixlore.dev>
References: <63877@nixpkgs.nixlore.dev> <63877.rc298411792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63877#discussion_r298629437
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/monitoring/loki.nix b/nixos/modules/services/monitoring/loki.nix
> @@ -0,0 +1,108 @@
> [...]
> +
> +      serviceConfig = let
> +        conf = if cfg.configFile == null
> +               then prettyJSON cfg.configuration
> +               else cfg.configFile;
> +      in
> +      {
> +        ExecStart = "${pkgs.grafana-loki}/bin/loki --config.file ${conf} ${concatStringsSep " " cfg.extraFlags}";

So if you use `extraFlags = [ '-some-flag' 'value' ];` it works?
