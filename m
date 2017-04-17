From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] make-disk-image: change to be less VM-centric
Date: Mon, 17 Apr 2017 15:30:47 +0000
Message-ID: <24964.rc111758947@nixpkgs.nixlore.dev>
In-Reply-To: <24964.patch.f1708a9d7d79@nixpkgs.nixlore.dev>
References: <24964@nixpkgs.nixlore.dev> <24964.patch.f1708a9d7d79@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24964#discussion_r111758947
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/make-disk-image.nix b/nixos/lib/make-disk-image.nix
> @@ -33,117 +33,134 @@
> [...]
>  }:
>  
>  with lib;
>  
> -pkgs.vmTools.runInLinuxVM (
> +let
> +  # Copied from https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/installer/cd-dvd/channel.nix
> +  channelSources = pkgs.runCommand "nixos-${config.system.nixosVersion}" {} ''

This chunk might not actually be necessary...
