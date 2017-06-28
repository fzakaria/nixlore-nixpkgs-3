From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: installer.nix test: test ZFS install use case
Date: Wed, 28 Jun 2017 12:46:56 +0000
Message-ID: <26917.rc124530367@nixpkgs.nixlore.dev>
In-Reply-To: <26917.rc124460649@nixpkgs.nixlore.dev>
References: <26917@nixpkgs.nixlore.dev> <26917.rc124460649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26917#discussion_r124530367
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -332,6 +334,39 @@ in {
> [...]
> +    {
> +      extraInstallerConfig = {
> +        boot.supportedFilesystems = [ "zfs" ];
> +      };
> +
> +      extraConfig = ''
> +        boot.supportedFilesystems = [ "zfs" ];
> +        boot.zfs.devNodes = "/dev/disk/by-uuid/";

This is unique to the qemu disks, as they don't have a `by-id` path.
