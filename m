From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Introduce virtualisation.libvirtd.qemuOvmf.
Date: Fri, 14 Jul 2017 14:18:19 +0000
Message-ID: <25397.rc127466785@nixpkgs.nixlore.dev>
In-Reply-To: <25397.rc115140489@nixpkgs.nixlore.dev>
References: <25397@nixpkgs.nixlore.dev> <25397.rc115140489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25397#discussion_r127466785
X-GitHub-Login: bjornfor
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

What about garbage collection? Does it matter if ```${pkgs.OVMF}/FV/OVMF_*``` disappear eventually?

I see that string gets copied to ```/var/lib/libvirt/qemu/DOMAIN.xml```:
```
...
  <os>
    <type arch='x86_64' machine='pc-i440fx-2.8'>hvm</type>
    <loader readonly='yes' type='pflash'>/nix/store/ykpjj629qspk0zrw3f21kv8mw2675asn-OVMF-2014-12-10/FV/OVMF_CODE.fd</loader>
    <nvram>/var/lib/libvirt/qemu/nvram/ubuntu-2_VARS.fd</nvram>
    <boot dev='hd'/>
  </os>
```
For DOMAIN.xml we already have code to refresh emulator path ```<emulator>/nix/store/.../bin/qemu-kvm</emulator>```. Do we have to add this for the ```<loader>``` above too?
