From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab-runner: support multiple services
Date: Mon, 13 Apr 2020 13:55:13 +0000
Message-ID: <84139.rc407489997@nixpkgs.nixlore.dev>
In-Reply-To: <84139.rc407458355@nixpkgs.nixlore.dev>
References: <84139@nixpkgs.nixlore.dev> <84139.rc407458355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84139#discussion_r407489997
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitlab-runner.nix b/nixos/modules/services/continuous-integration/gitlab-runner.nix
> @@ -1,160 +1,454 @@
> [...]
> +        (hashString "md5" (toJSON service)))}"
> +      service)
> +    cfg.services);
> +  configPath = "/var/lib/gitlab-runner/.gitlab-runner/config.toml";
> +  configureScript = pkgs.writeShellScriptBin "gitlab-runner-configure" (
> +    if (cfg.configFile != null) then ''
> +      mkdir -p $(dirname ${configPath})
> +      cp ${cfg.configFile} ${configPath}

Ok but what is the advantage of using `DynamicUser` over the existing `gitlab-runner` user?
