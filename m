From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu-guest-agent: init module
Date: Thu, 19 Apr 2018 13:48:33 +0000
Message-ID: <39099.rc182751523@nixpkgs.nixlore.dev>
In-Reply-To: <39099.patch.ca0604190e44@nixpkgs.nixlore.dev>
References: <39099@nixpkgs.nixlore.dev> <39099.patch.ca0604190e44@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39099#discussion_r182751523
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/qemu-vm.nix b/nixos/modules/virtualisation/qemu-vm.nix
> @@ -343,6 +343,15 @@ in
>              (<literal>virtio</literal> or <literal>scsi</literal>).
>            '';
>          };
> +
> +      guestAgent =

For consistency with other options I suggest calling this `guestAgent.enable` or `useGuestAgent`.
Also, spelling should be unified beween `guestAgent` for one option and `qemu-guest-agent` for the other.
