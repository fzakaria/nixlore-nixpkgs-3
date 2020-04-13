From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab-runner: support multiple services
Date: Mon, 13 Apr 2020 12:38:46 +0000
Message-ID: <84139.rc407458355@nixpkgs.nixlore.dev>
In-Reply-To: <84139.patch.3853c2711126@nixpkgs.nixlore.dev>
References: <84139@nixpkgs.nixlore.dev> <84139.patch.3853c2711126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84139#discussion_r407458355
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

I did another rebuild today and this line broke witht he following error:

```
gitlab-runner-configure[8328]: cp: cannot create regular file '/var/lib/gitlab-runner/.gitlab-runner/config.toml': Permission denied
```

The reason I think is that the uid of `/var/lib/private/gitlab-runner`, which is the directory `/var/lib/gitlab-runner` points to, has a different uid. I asume that has to do with the usage of `DynamicUser`.

Are you sure this always works in the case of a generated config file?

Should it really be an issue with `DynamicUser` I'm wondering if it is worht using it. The uid/gid for gitlab-runner are already reserved in NixOS so we might as well use them. It might also make things easier when the shell executor is used as the uids are predictable.
