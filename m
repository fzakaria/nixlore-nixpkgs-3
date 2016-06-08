From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS build-vm does not know virtualisation.diskSize
Date: Wed, 08 Jun 2016 20:39:42 +0000
Message-ID: <16076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16076
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Issue description & Steps to reproduce

On current master (bdb8baf) and at least since 0b3e1f8:
```
$ nixos-rebuild build-vm -I nixpkgs=$HOME/projects/nixpkgs
building Nix...
error: The option `virtualisation.diskSize' defined in `/home/layus/projects/nix_config/inginious-server.nix' does not exist.
(use ‘--show-trace’ to show detailed location information)
error: The option `virtualisation.diskSize' defined in `/home/layus/projects/nix_config/inginious-server.nix' does not exist.
(use ‘--show-trace’ to show detailed location information)
building the system configuration...
# the build proceeds normally from here.
```
Importing `<nixos/modules/virtualisation/qemu-vm.nix>` fixes the first part, but breaks the vm build :disappointed:
```
building Nix...
building the system configuration...
error: The option `virtualisation.writableStore' in `/home/layus/projects/nixpkgs/nixos/modules/virtualisation/qemu-vm.nix' is already declared in `/nix/store/8vs3b5l91pklnczz9rqmmdr5bw32bmnh-nixos-16.09pre82105.7465bcd/nixos/nixos/modules/virtualisation/qemu-vm.nix'.
(use ‘--show-trace’ to show detailed location information)
```
... which is kind of expected.

Importing `<nixpkgs/nixos/modules/virtualisation/qemu-vm.nix>` fixes all the warnings.

Is this the expected behavior? What has changed from one month ago where everything went fine without imports?
## Technical details
- nixos-version: 16.09.git.aa8bc97M (Flounder)
- nix-env --version: nix-env (Nix) 1.11.2
- nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion: "16.09pre82105.7465bcd"

/cc @nbp as you master the module import system :-).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16076
