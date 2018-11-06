From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bcachefs root support
Date: Tue, 06 Nov 2018 00:00:08 +0000
Message-ID: <49671.rc230959010@nixpkgs.nixlore.dev>
In-Reply-To: <49671.rc230664576@nixpkgs.nixlore.dev>
References: <49671@nixpkgs.nixlore.dev> <49671.rc230664576@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49671#discussion_r230959010
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/bcachefs.nix b/nixos/modules/tasks/filesystems/bcachefs.nix
> @@ -1,26 +1,52 @@
> [...]
> -    # use kernel package with bcachefs support until it's in mainline
> -    boot.kernelPackages = pkgs.linuxPackages_testing_bcachefs;
> -    boot.initrd.availableKernelModules = mkIf inInitrd [ "bcachefs" ];
> -
> -    boot.initrd.extraUtilsCommands = mkIf inInitrd
> +  openCommand = name: fs: 
> +    let
> +      firstDevice = head (splitString ":" fs.device); # we need only unlock one device manually, and cannot pass multiple at once

Yes, this is a limitation of upstream, as per the comment below. Thanks for your persistence in bringing this to light.
