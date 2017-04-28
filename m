From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: implement option to disable automatic kernel module loading
Date: Fri, 28 Apr 2017 14:14:28 +0000
Message-ID: <24681.rc113939688@nixpkgs.nixlore.dev>
In-Reply-To: <24681.rc113934532@nixpkgs.nixlore.dev>
References: <24681@nixpkgs.nixlore.dev> <24681.rc113934532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24681#discussion_r113939688
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/disable-kernel-module-autoloading.nix b/nixos/modules/security/disable-kernel-module-autoloading.nix
> @@ -0,0 +1,38 @@
> [...]
> +  };
> +
> +  config = mkIf config.security.disableKernelModuleAutoloading {
> +    systemd.services.disable-kernel-module-autoloading = rec {
> +      description = "Disable automatic kernel module loading";
> +
> +      wantedBy = [ config.systemd.defaultUnit ];
> +      after = [ "systemd-modules-load.service" ] ++ wantedBy;

I had initially hoped that ordering after the default target would suffice, but it makes sense to be conservative here to make it maximally robust. I'll add the suggested ordering.
