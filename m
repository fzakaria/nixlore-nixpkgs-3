From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Flume module
Date: Sun, 02 Jun 2019 00:24:47 +0000
Message-ID: <60680.rc289622293@nixpkgs.nixlore.dev>
In-Reply-To: <60680.patch.5d8013c60764@nixpkgs.nixlore.dev>
References: <60680@nixpkgs.nixlore.dev> <60680.patch.5d8013c60764@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60680#discussion_r289622293
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/misc/apache-flume.nix b/nixos/modules/services/misc/apache-flume.nix
> @@ -0,0 +1,138 @@
> [...]
> +  flumeEnvSh = pkgs.writeTextDir "flume-env.sh" cfg.flumeEnvSh;
> +  flumeConf = pkgs.writeText "flume.conf" cfg.flumeConf;
> +  logConfig = pkgs.writeText "log4j.properties" cfg.log4jProperties;
> +
> +in {
> +
> +  options.services.apache-flume = {
> +    enable = mkOption {

There's `mkEnableOption` for that.
