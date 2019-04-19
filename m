From: "shatsky" <shatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot install OVMF with SeaBIOS CSM
Date: Fri, 19 Apr 2019 10:30:38 +0000
Message-ID: <59881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59881
X-GitHub-Login: shatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I've enabled libvirtd, got OVMF firmware in `/run/libvirt/nix-ovmf/OVMF_CODE.fd`, symlinked to `/nix/store/5bgi298wvmbgkz95s61ifwaihz68b0wb-OVMF-2017-12-05-fd/FV/OVMF_CODE.fd`. However, VM using it can't boot from MBR-partitioned disk with MBR bootloader or floppy image, it just drops to EFI shell. I guess OVMF is built without SeaBIOS CSM which is required to boot from pre-EFI media. I see there is OVMF-CSM defined in nixpkgs; installing `nixpkgs.OVMF-CSM`, as well as `nixpkgs.OVMF` with or without `--arg seabios true`, only installs same "out" output of the same expression which produces that "fd" output which contains actual image used by qemu.

I see that both OVMF-CSM is defined in https://github.com/NixOS/nixpkgs/blob/master/pkgs/top-level/all-packages.nix#L14235 which looks suspicious to me, does it really revert `seabios = null` which is set in preceding one? How can I check which arguments the expression which produced store path had been given? And how can I install CSM-enabled OVMF? Anyway, `nix-env -iA nixos.OVMF` and `nix-env -iA nixos.OVMF-CSM` producing same result looks like a bug.

### Steps to reproduce

Add following to your configuration.nix:

` virtualisation.libvirtd.enable = true;`
`  environment.systemPackages = with pkgs; [
    OVMF-CSM
  ];
`

or run `nix-env -iA nixos.OVMF-CSM`. Try to locate CSM-enabled OVMF image.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.34, NixOS, 19.03.172231.7b36963e7a7 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(eugene): `"nixos-unstable-19.09pre175916.1fc591f9a5b"`
 - channels(root): `"nixos-19.03.172231.7b36963e7a7"`
 - channels(doctor): `"nixpkgs-19.03pre153206.f753852e11d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59881
