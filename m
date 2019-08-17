From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] installation-device.nix: explain sshd usage, don't include clone-config
Date: Sat, 17 Aug 2019 22:00:09 +0000
Message-ID: <63773.rc314960657@nixpkgs.nixlore.dev>
In-Reply-To: <63773.rc297450240@nixpkgs.nixlore.dev>
References: <63773@nixpkgs.nixlore.dev> <63773.rc297450240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63773#discussion_r314960657
X-GitHub-Login: flokli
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

I pushed a new version, which sets `installer.cloneConfig = false;` instead.

This only seemed to be necessary for `sd-image.nix`.
