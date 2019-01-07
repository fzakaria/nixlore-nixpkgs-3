From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libvirt: support proper networking in user session
Date: Mon, 07 Jan 2019 07:44:57 +0000
Message-ID: <53204.rc245569171@nixpkgs.nixlore.dev>
In-Reply-To: <53204.patch.28563ef5cb83@nixpkgs.nixlore.dev>
References: <53204@nixpkgs.nixlore.dev> <53204.patch.28563ef5cb83@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53204#discussion_r245569171
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -177,17 +185,23 @@ in {
> [...]
>        '';
>  
>        serviceConfig = {
>          Type = "notify";
>          KillMode = "process"; # when stopping, leave the VMs alone
>          Restart = "no";
> +        LogsDirectory = "libvirt/qemu";
> +        RuntimeDirectory = [ "libvirt/dnsmasq" "libvirt/nix-ovmf" ];

You're right - nicely spotted.
