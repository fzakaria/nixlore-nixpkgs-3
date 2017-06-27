From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: installer.nix test: test ZFS install use case
Date: Tue, 27 Jun 2017 23:56:45 +0000
Message-ID: <26917.rc124425201@nixpkgs.nixlore.dev>
In-Reply-To: <26917.patch.b0a4c2c33f70@nixpkgs.nixlore.dev>
References: <26917@nixpkgs.nixlore.dev> <26917.patch.b0a4c2c33f70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26917#discussion_r124425201
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer.nix b/nixos/tests/installer.nix
> @@ -332,6 +334,40 @@ in {
> [...]
> +      extraInstallerConfig = {
> +        boot.supportedFilesystems = [ "zfs" ];
> +      };
> +
> +      extraConfig = ''
> +        boot.supportedFilesystems = [ "zfs" ];
> +        boot.loader.grub.zfsSupport = true;
> +        boot.zfs.devNodes = "/dev/disk/by-uuid/";

qemu vda disks don't have an ID, and don't show up in the default `/dev/disk/by-id`.
