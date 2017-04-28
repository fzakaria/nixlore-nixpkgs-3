From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: implement option to disable automatic kernel module loading
Date: Fri, 28 Apr 2017 13:53:41 +0000
Message-ID: <24681.rc113935203@nixpkgs.nixlore.dev>
In-Reply-To: <24681@nixpkgs.nixlore.dev>
References: <24681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24681#discussion_r113935203
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/disable-kernel-module-autoloading.nix b/nixos/modules/security/disable-kernel-module-autoloading.nix
> @@ -0,0 +1,38 @@
> [...]
> +  options = {
> +    security.disableKernelModuleAutoloading = mkOption {
> +      type = types.bool;
> +      default = false;
> +      description = ''
> +        Disable automatic kernel module loading once the system is fully
> +        initialised.  Module loading will be disabled until next reboot.
> +        Problems caused by delayed module loading are fixed by adding the

`are fixed by` -> `can be fixed by`.
