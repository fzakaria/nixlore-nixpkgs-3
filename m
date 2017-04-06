From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: implement option to disable automatic kernel module loading
Date: Thu, 06 Apr 2017 16:34:19 +0000
Message-ID: <24681.rc110209373@nixpkgs.nixlore.dev>
In-Reply-To: <24681@nixpkgs.nixlore.dev>
References: <24681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24681#discussion_r110209373
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/disable-kernel-module-autoloading.nix b/nixos/modules/security/disable-kernel-module-autoloading.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  config = mkIf config.security.disableKernelModuleAutoloading {
> +    systemd.services.disable-kernel-module-autoloading = rec {
> +      description = "Disable automatic kernel module loading";
> +
> +      # Assume that all legitimate module loading has occurred by the time
> +      # we're activated.  NOTE: may not hold if X11 is enabled but not
> +      # configured to run automatically.

I would move this comment, to the description as well. It should be also mentioned that kernel module loading is disabled after configured kernel modules are loaded.
