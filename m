From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/install-grub: include child configs in grub menu
Date: Mon, 27 Aug 2018 14:27:18 +0000
Message-ID: <45345.rc212995291@nixpkgs.nixlore.dev>
In-Reply-To: <45345.rc211648304@nixpkgs.nixlore.dev>
References: <45345@nixpkgs.nixlore.dev> <45345.rc211648304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45345#discussion_r212995291
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/installer-child.nix b/nixos/tests/installer-child.nix
> @@ -0,0 +1,246 @@
> [...]
> +      # $machine->succeed("nixos-install < /dev/null >&2");
> +
> +      $machine->succeed("cat /mnt/boot/grub/grub.cfg >&2");
> +      $machine->succeed("umount /mnt/boot || true");
> +      $machine->succeed("umount /mnt");
> +      $machine->succeed("sync");
> +
> +      $machine->shutdown;

I believe you found your own answer with `sudo grub-reboot 1`.

The `sudo` isn't necessary here since it already is running using root privileges, AFAICT.
