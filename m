From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/pcscd: use /etc/reader.conf.d
Date: Sun, 27 Dec 2026 11:46:59 +0000
Message-ID: <608014.rc5066086400@nixpkgs.nixlore.dev>
In-Reply-To: <608014.patch.4b732f079a3a@nixpkgs.nixlore.dev>
References: <608014@nixpkgs.nixlore.dev> <608014.patch.4b732f079a3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608014#discussion_r5066086400
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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

I intentionally kept this line explicit, will remove that with https://github.com/NixOS/nixpkgs/pull/607638 (which touches the package)
