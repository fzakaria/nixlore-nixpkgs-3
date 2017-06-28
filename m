From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos: installer.nix test: test ZFS install use case
Date: Wed, 28 Jun 2017 06:26:44 +0000
Message-ID: <26917.rc124460649@nixpkgs.nixlore.dev>
In-Reply-To: <26917.patch.b0a4c2c33f70@nixpkgs.nixlore.dev>
References: <26917@nixpkgs.nixlore.dev> <26917.patch.b0a4c2c33f70@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26917#discussion_r124460649
X-GitHub-Login: Mic92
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

Interesting. I never needed this line. Maybe because I use cryptsetup.
