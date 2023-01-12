From: "NiklasGollenstede" <NiklasGollenstede@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Change virtualization-options for nixos-rebuild build-vm
Date: Thu, 12 Jan 2023 16:45:23 +0000
Message-ID: <59219.c1380705305@nixpkgs.nixlore.dev>
In-Reply-To: <59219@nixpkgs.nixlore.dev>
References: <59219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59219#issuecomment-1380705305
X-GitHub-Login: NiklasGollenstede
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thinking about it a bit more, what is really wrong here are the options search and the manual.

Since `nixos/modules/virtualisation/qemu-vm.nix` is not imported by default (and I guess this fact is not known to either the search or the manual), `virtualisation.{fileSystems,memorySize,msize,diskSize,diskImage,bootDevice,emptyDiskImages,graphics,resolution,cores,sharedDirectories,additionalPaths,forwardPorts,vlans,writableStore,writableStoreUseTmpfs,host,qemu,useNixStoreImage,useBootLoader,useEFIBoot,efi,useDefaultFilesystems,efiVars,bios}` are not available as an option.

But `nixos/modules/bootloader/extlinux.nix.md` imports that file into the `virtualisation.vmVariant`(`WithBootLoader`) configs. The `virtualisation.{...}` options are available as sub-options here, but are hidden by the `mkOption { visible = "shallow"; }` (cuz otherwise the whole option tree would be duplicated here?).

IMHO it actually makes quite a lot of sense the way that it _works_, but the documentation is wrong, and it would be bad if it was correct (all those options should not be bunched in with other virtualization technologies in `virtualisation.*`).
Also, maybe `virtualisation.{...}` should be renamed to `vm.{...}` (or something), to make e.g. `virtualisation.vmVariant.virtualisation.cores` a bit less redundant/confusing/verbose (as `virtualisation.vmVariant.vm.cores`).
