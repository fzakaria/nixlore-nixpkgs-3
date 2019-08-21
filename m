From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-generate-config: add `system.copySystemConfiguration = true;`
Date: Wed, 21 Aug 2019 17:59:53 +0000
Message-ID: <24707.rc316321687@nixpkgs.nixlore.dev>
In-Reply-To: <24707.rc309461046@nixpkgs.nixlore.dev>
References: <24707@nixpkgs.nixlore.dev> <24707.rc309461046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24707#discussion_r316321687
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/installer/tools/nixos-generate-config.pl b/nixos/modules/installer/tools/nixos-generate-config.pl
> @@ -615,6 +615,13 @@ sub multiLineList {
>    #   uid = 1000;
>    # };
>  
> +  # Copies this file into the resulting profile.
> +  # It can be found in every profile in /nix/var/nix/profiles/ ,
> +  # and the currently used one at /run/current-system/ .
> +  # Note that this only copies configuration.nix,
> +  # and not any included files like hardware-configuration.nix.

Or even like this:
```
# If you don't do backups of this file, it is a good idea to set this option to `true`.
# Then, if you accidentally remove configuration.nix, you can find it in
# - /run/current-system/configuration.nix (last one)
# - /nix/var/nix/profiles/system-*/configuration.nix (old versions)
system.copySystemConfiguration = false;
```
