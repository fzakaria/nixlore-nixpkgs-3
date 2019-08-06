From: "xvello" <xvello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add bluez-qt as an explicit dependency of plasma5
Date: Tue, 06 Aug 2019 19:56:16 +0000
Message-ID: <66226@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66226
X-GitHub-Login: xvello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When bluetooth is enabled, we install bluedevil, but
its applet cannot work without the qml components in
bluez-qt.

Superseedes #65440 that failed to address the issue.


### Before

> $ nix-store --query --references /nix/store/5ifkwg7dd3shx0b2mdkblndkciijzdsj-system-path | grep blue
> /nix/store/gxr9ghrlykn6ckbpzbhzg1rnpv8k6kd7-bluez-5.50
> /nix/store/fgc6w3p2cg2376bmydsby1i2j57d5d4x-bluedevil-5.15.5

### After

> $ nix-store --query --references /nix/store/qsf5zfsv512xv48xl8r12nsd3mwdp8np-system-path.drv | grep blue
> /nix/store/4jlnp6bbhkl6awy79npd679nbmr7nxni-bluez-qt-5.58.0.drv
> /nix/store/frzjhks2hajprx4xfryr039q27ph6sx6-bluez-5.50.drv
> /nix/store/xjmx891ndia8696n9xw6q61hybiib4z0-bluedevil-5.15.5.drv

###### Notify maintainers

cc @ttuegel

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66226
base-commit: ee4b93eab4fe7e97340810eb1b275a26117c8d05
