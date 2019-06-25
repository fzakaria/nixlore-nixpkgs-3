From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_Add_configurationLimit_to_systemd-boot_to_preve?= =?utf-8?q?nt_running_out_of_disk=E2=80=A6?=
Date: Tue, 25 Jun 2019 12:35:36 +0000
Message-ID: <63766.rc297163239@nixpkgs.nixlore.dev>
In-Reply-To: <63766.rc297135128@nixpkgs.nixlore.dev>
References: <63766@nixpkgs.nixlore.dev> <63766.rc297135128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63766#discussion_r297163239
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix b/nixos/modules/system/boot/loader/systemd-boot/systemd-boot.nix
> @@ -55,6 +55,16 @@ in {
> [...]
>  
> +    configurationLimit = mkOption {
> +      default = 0;
> +      example = 120;
> +      type = types.int;
> +      description = ''
> +        Maximum of configurations in boot menu. Otherwise boot partition could
> +        run out of disk space.

BTW the word "otherwise" implies that it *can't* run out of disk space if you do set a limit, which isn't the case.
