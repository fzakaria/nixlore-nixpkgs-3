From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] installation-device.nix: explain sshd usage, don't include clone-config
Date: Wed, 26 Jun 2019 01:06:40 +0000
Message-ID: <63773.rc297450240@nixpkgs.nixlore.dev>
In-Reply-To: <63773.patch.f71fd79ff075@nixpkgs.nixlore.dev>
References: <63773@nixpkgs.nixlore.dev> <63773.patch.f71fd79ff075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63773#discussion_r297450240
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/installation-device.nix b/nixos/modules/profiles/installation-device.nix
> @@ -10,10 +10,6 @@ with lib;
>        ../installer/scan/detected.nix
>        ../installer/scan/not-detected.nix
>  
> -      # Allow "nixos-rebuild" to work properly by providing
> -      # /etc/nixos/configuration.nix.
> -      ./clone-config.nix
> -

`nixos/modules/installer/virtualbox-demo.nix` was using `installer.cloneConfigExtra` from this import.

```
~/tmp/nixpkgs/nixpkgs-PR63773 2 $ nix-instantiate --arg nixpkgs '{ outPath=./.; revCount=999999; shortRev="ofborg"; }' .
/nixos/release-combined.nix -A tested
warning: dumping very large path (> 256 MiB); this may run out of memory
error: The option `installer' defined in `/Users/samuel/tmp/nixpkgs/nixpkgs-PR63773/nixos/modules/installer/virtualbox-demo.nix'
does not exist.
(use '--show-trace' to show detailed location information)
```

In addition, the cloneConfig system for installer isos is desired. Let's say I need to rebuild with a specific setting for doing something, there is currently a loss of function.

I think, instead, `installer.cloneConfig` should be set to `false` on image types where the installation media is also the installation target.
