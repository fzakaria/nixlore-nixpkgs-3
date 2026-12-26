From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/pcscd: use /etc/reader.conf.d
Date: Sat, 26 Dec 2026 23:56:11 +0000
Message-ID: <607638.rc5063553901@nixpkgs.nixlore.dev>
In-Reply-To: <607638.patch.899f256fe22a@nixpkgs.nixlore.dev>
References: <607638@nixpkgs.nixlore.dev> <607638.patch.899f256fe22a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607638#discussion_r5063553901
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226235611.g8je2AKtWTtZaCvEB8vwmE0ylb9rIynbAZyHZYQk5Lk@z>

> diff --git a/nixos/modules/services/hardware/pcscd.nix b/nixos/modules/services/hardware/pcscd.nix
> @@ -126,17 +126,10 @@ in
> [...]
> -      # around it, we force the path to the cfgFile.
> -      #
> -      # https://github.com/NixOS/nixpkgs/issues/121088
> +      # Honor extraArgs
>        serviceConfig.ExecStart = [
>          ""
> -        "${lib.getExe cfg.package} -f -x -c ${cfgFile} ${lib.escapeShellArgs cfg.extraArgs}"
> +        "${lib.getExe cfg.package} --foreground --auto-exit ${lib.escapeShellArgs cfg.extraArgs}"

I think we can just delete the `ExecStart` override now and put the args in the `PCSCD_ARGS` environment variable.
