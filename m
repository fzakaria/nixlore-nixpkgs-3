From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab-runner: support multiple services
Date: Sat, 11 Apr 2020 22:11:11 +0000
Message-ID: <84139.rc407116410@nixpkgs.nixlore.dev>
In-Reply-To: <84139.patch.3853c2711126@nixpkgs.nixlore.dev>
References: <84139@nixpkgs.nixlore.dev> <84139.patch.3853c2711126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84139#discussion_r407116410
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/continuous-integration/gitlab-runner.nix b/nixos/modules/services/continuous-integration/gitlab-runner.nix
> @@ -1,160 +1,451 @@
> [...]
> +    "${name}_${config.networking.hostName}_${unsafeDiscardStringContext (
> +        substring 0 12
> +        (hashString "md5" (toJSON service)))}"
> +      service)
> +    cfg.services);
> +  configPath = "/var/lib/gitlab-runner/.gitlab-runner/config.toml";
> +  configureScript = pkgs.writeShellScriptBin "gitlab-runner-configure" (
> +    if (cfg.configFile != null) then "cp ${cfg.configFile} ${configPath}" else ''

This doesn't work yet.

```gitlab-runner-configure[3294]: cp: cannot create regular file '/var/lib/gitlab-runner/.gitlab-runner/config.toml': No such file or directory```

I think the directory structure is not yet created at this point in time.

```suggestion
    if (cfg.configFile != null) then "mkdir -p /var/lib/gitlab-runner/.gitlab-runner && cp ${cfg.configFile} ${configPath}" else ''
```

Works. Not sure this is the proper way tough.
