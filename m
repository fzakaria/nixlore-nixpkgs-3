From: "edude03" <edude03@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] WIP: Add frakti to run kubernetes pods in KVM
Date: Sat, 08 Jul 2017 02:22:55 +0000
Message-ID: <21966.rc126272149@nixpkgs.nixlore.dev>
In-Reply-To: <21966.patch.d0a552bf8c7f@nixpkgs.nixlore.dev>
References: <21966@nixpkgs.nixlore.dev> <21966.patch.d0a552bf8c7f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21966#discussion_r126272149
X-GitHub-Login: edude03
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/hyperd.nix b/nixos/modules/virtualisation/hyperd.nix
> @@ -0,0 +1,145 @@
> [...]
> +
> +    systemd.sockets.virtlockd = {
> +      description = "Virtual machine lock manager socket";
> +      wantedBy = [ "sockets.target" ];
> +      listenStreams = [ "/run/libvirt/virtlockd-sock" ];
> +    };
> +
> +    systemd.services.virtlockd = {

had to comment this out because it conflicts with libvirtd, maybe libvirtd just needs to be a dependency for this?

The exact error is `error: The unique option `systemd.services.virtlockd.description' is defined multiple times, in `/etc/nixos/nixpkgs/nixos/modules/virtualisation/libvirtd.nix' and `/etc/nixos/nixpkgs/nixos/modules/virtualisation/hyperd.nix'.` for reference
