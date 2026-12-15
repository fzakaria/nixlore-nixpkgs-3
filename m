From: "beviu" <beviu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/bcachefs: run bcachefs-mount-generator in the initrd
Date: Tue, 15 Dec 2026 03:52:48 +0000
Message-ID: <578221.rc4923992628@nixpkgs.nixlore.dev>
In-Reply-To: <578221.rc4524857074@nixpkgs.nixlore.dev>
References: <578221@nixpkgs.nixlore.dev> <578221.rc4524857074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578221#discussion_r4923992628
X-GitHub-Login: beviu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/filesystems/bcachefs.nix b/nixos/modules/tasks/filesystems/bcachefs.nix
> @@ -215,6 +215,13 @@ in
>          ];
>  
>          boot.initrd.systemd.packages = [ cfg.package ];
> +        # Link bcachefs-mount-generator to set TimeoutSec=infinity on mounts.
> +        # Versions before 1.39.7 don't read $SYSTEMD_SYSROOT_FSTAB, so they
> +        # would find no filesystems in our initrd.
> +        boot.initrd.systemd.contents = lib.mkIf (lib.versionAtLeast cfg.package.version "1.39.7") {

If you remove the if, would something break?
- If the generator finds no filesystem, it's not strictly worse than the current behavior with no generator.
- For even older versions, would that break the initrd derivation? If so, you you could probably override bcachefs-tools to add a dummy generator. If not, but it would produce a non-working generator, note that Systemd will continue even if executing the generator fails (https://github.com/systemd/systemd/blob/main/src/core/manager.c#L4480).

Also nit: I would remove the "Link bcachefs-mount-generator to set TimeoutSec=infinity on mounts." comments in case the generator gains more functionality later.
