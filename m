From: "adamcstephens" <adamcstephens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prebuilt lxc/lxd images of nixos?
Date: Tue, 05 Sep 2023 18:36:58 +0000
Message-ID: <43781.c1707132209@nixpkgs.nixlore.dev>
In-Reply-To: <43781@nixpkgs.nixlore.dev>
References: <43781@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43781#issuecomment-1707132209
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The container images have been renamed and VM images have been added, for both aarch64 and x86_64. I should note that aarch64 has not been well tested, so please open an issue if you encounter problems.

Container images should have `security.nesting: true` set

https://hydra.nixos.org/job/nixos/trunk-combined/nixos.lxdContainerImage.x86_64-linux
https://hydra.nixos.org/job/nixos/trunk-combined/nixos.lxdContainerMeta.x86_64-linux
https://hydra.nixos.org/job/nixos/trunk-combined/nixos.lxdContainerImage.aarch64-linux
https://hydra.nixos.org/job/nixos/trunk-combined/nixos.lxdContainerMeta.aarch64-linux

Virtual machines should have `security.secureboot: false` set

https://hydra.nixos.org/job/nixos/trunk-combined/nixos.lxdVirtualMachineImage.x86_64-linux
https://hydra.nixos.org/job/nixos/trunk-combined/nixos.lxdVirtualMachineImageMeta.x86_64-linux
https://hydra.nixos.org/job/nixos/trunk-combined/nixos.lxdVirtualMachineImage.aarch64-linux
https://hydra.nixos.org/job/nixos/trunk-combined/nixos.lxdVirtualMachineImageMeta.aarch64-linux

### custom images

You can also build your own images by importing the relevant LXD module (lxc-container or lxd-virtual-machine) and then building the necessary outputs.

#### container

import `modules/virtualisation/lxc-container.nix` and build `config.system.build.tarball` for the root tarball and `config.system.build.metadata` for the metadata

#### virtual-machine

import `modules/virtualisation/lxd-virtual-machine.nix` and build `config.system.build.qemuImage` for the root qcow2 image and `config.system.build.metadata` for the metadata
