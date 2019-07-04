From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] system.autoUpgrade: optionally allow rebooting the system on kernel change
Date: Thu, 04 Jul 2019 07:57:08 +0000
Message-ID: <64267.rc300273525@nixpkgs.nixlore.dev>
In-Reply-To: <64267.patch.4b5c00fff931@nixpkgs.nixlore.dev>
References: <64267@nixpkgs.nixlore.dev> <64267.patch.4b5c00fff931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64267#discussion_r300273525
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/auto-upgrade.nix b/nixos/modules/tasks/auto-upgrade.nix
> @@ -78,11 +88,27 @@ let cfg = config.system.autoUpgrade; in
> [...]
>  
> -      path = [ pkgs.gnutar pkgs.xz.bin pkgs.gitMinimal config.nix.package.out ];
> +      path = [ pkgs.coreutils pkgs.gnutar pkgs.xz.bin pkgs.gitMinimal config.nix.package.out ];
>  
>        script = ''
> -        ${config.system.build.nixos-rebuild}/bin/nixos-rebuild switch ${toString cfg.flags}
> -      '';
> +        ${lib.optionalString cfg.allowReboot ''

It would be clearer to do like this:
```
script =
  let nixos-rebuild = "${config.system.build.nixos-rebuild}/bin/nixos-rebuild";
in if !cfg.allowReboot then 
   ''
      ${nixos-rebuild} switch ${toString cfg.flags}
   '' else ''
      ... reboot script
   '';
```
