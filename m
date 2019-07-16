From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] openrazer: init at 2.6.0
Date: Tue, 16 Jul 2019 21:27:32 +0000
Message-ID: <64552.rc304126962@nixpkgs.nixlore.dev>
In-Reply-To: <64552.patch.e9b167bef4a7@nixpkgs.nixlore.dev>
References: <64552@nixpkgs.nixlore.dev> <64552.patch.e9b167bef4a7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64552#discussion_r304126962
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/openrazer.nix b/nixos/modules/hardware/openrazer.nix
> @@ -0,0 +1,160 @@
> [...]
> +        description = ''
> +          Which package to use as the openrazer driver.
> +        '';
> +      };
> +
> +      kernelModules = mkOption {
> +        type = types.listOf (types.enum drivers);
> +        default = drivers;

Is there any harm in just adding all drivers unconditionally without an option? People can still exclude problematic ones if absolutely needed with `boot.blacklistedKernelModules`
