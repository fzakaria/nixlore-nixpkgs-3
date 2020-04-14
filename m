From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab-runner: support multiple services
Date: Tue, 14 Apr 2020 14:44:50 +0000
Message-ID: <84139.rc408193805@nixpkgs.nixlore.dev>
In-Reply-To: <84139.rc407458355@nixpkgs.nixlore.dev>
References: <84139@nixpkgs.nixlore.dev> <84139.rc407458355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84139#discussion_r408193805
X-GitHub-Login: flokli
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

@bachp you might have run into the following:

> Except in case of ConfigurationDirectory=, the innermost specified directories will be owned by the user and group
> specified in User= and Group=. If the specified directories already exist and their owning user or group do not match the
> configured ones, all files and directories below the specified directories as well as the directories themselves will have
> their file ownership recursively changed to match what is configured. As an optimization, if the specified directories are
> already owned by the right user and group, files and directories below of them are left as-is, even if they do not match
> what is requested. The innermost specified directories will have their access mode adjusted to the what is specified in
> RuntimeDirectoryMode=, StateDirectoryMode=, CacheDirectoryMode=, LogsDirectoryMode= and ConfigurationDirectoryMode=.

I can't think of many reasons about how this could have happened, except leftover state from a previous version of the module. I'd prefer if we could keep not running the configuration script as root. If the reason @bachp ran into is a valid problem during migration, we could set
```
StateDirectory = "gitlab-runner gitlab-runner/.gitlab-runner";
```

to ensure files in there are properly chown'ed - I assume we want to keep the `.gitlab-runner` folder, and not just place `config.toml` at `/var/lib/gitlab-runner/config.toml`, right?
