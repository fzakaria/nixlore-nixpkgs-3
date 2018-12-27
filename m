From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: add preferLocalBuild=true; on derivations for config files and closureInfo
Date: Thu, 27 Dec 2018 00:49:42 +0000
Message-ID: <50504.rc244065546@nixpkgs.nixlore.dev>
In-Reply-To: <50504.patch.a915b3331594@nixpkgs.nixlore.dev>
References: <50504@nixpkgs.nixlore.dev> <50504.patch.a915b3331594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50504#discussion_r244065546
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitlab-runner.nix b/nixos/modules/services/continuous-integration/gitlab-runner.nix
> @@ -8,6 +8,7 @@ let
>      if (cfg.configFile == null) then
>        (pkgs.runCommand "config.toml" {
>          buildInputs = [ pkgs.remarshal ];
> +        preferLocalBuild = true;

A `toTOML` would fit well into `nixos/lib` btw.
