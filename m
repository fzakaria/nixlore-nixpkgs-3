From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gitlab-runner: support multiple services
Date: Tue, 14 Apr 2020 15:17:32 +0000
Message-ID: <84139.rc408220248@nixpkgs.nixlore.dev>
In-Reply-To: <84139.rc407458355@nixpkgs.nixlore.dev>
References: <84139@nixpkgs.nixlore.dev> <84139.rc407458355@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84139#discussion_r408220248
X-GitHub-Login: misuzu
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

> If you set `StateDirectory` as described above, systemd takes care of doing the `chown` before running the script as the dynamic user.

This seems to break everything:
```
systemd[1]: Starting Gitlab Runner...
systemd[16178]: gitlab-runner.service: Failed to set up special execution directory in /var/lib: File exists
systemd[16178]: gitlab-runner.service: Failed at step STATE_DIRECTORY spawning /nix/store/5i32p4sygpy1lxcfjajyfmsil6174g7c-gitlab-runner-configure/bin/gitlab-runner-configure: File exists
systemd[1]: gitlab-runner.service: Control process exited, code=exited, status=238/STATE_DIRECTORY
systemd[1]: gitlab-runner.service: Failed with result 'exit-code'.
systemd[1]: Failed to start Gitlab Runner.
```
Removing `/var/lib/gitlab-runner` and `/var/lib/private/gitlab-runner` doesn't help.
