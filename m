From: "clefru" <clefru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Introduce virtualisation.libvirtd.qemuOvmf.
Date: Mon, 08 May 2017 11:50:44 +0000
Message-ID: <25397.rc115229862@nixpkgs.nixlore.dev>
In-Reply-To: <25397.rc115140489@nixpkgs.nixlore.dev>
References: <25397@nixpkgs.nixlore.dev> <25397.rc115140489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25397#discussion_r115229862
X-GitHub-Login: clefru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/libvirtd.nix b/nixos/modules/virtualisation/libvirtd.nix
> @@ -14,6 +14,9 @@ let
>      ${cfg.extraConfig}
>    '';
>    qemuConfigFile = pkgs.writeText "qemu.conf" ''
> +    ${optionalString cfg.qemuOvmf ''
> +      nvram = ["${pkgs.OVMF}/FV/OVMF_CODE.fd:${pkgs.OVMF}/FV/OVMF_VARS.fd"]

No, libvirtd copies the VARS (or the whole firmware) into /var/lib/libvirt/qemu/nvram when creating VMs. Here is the copy loop: https://github.com/libvirt/libvirt/blob/master/src/qemu/qemu_process.c#L3995

Also I tested this successfully.
