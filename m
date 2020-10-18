From: "joseph-long" <joseph-long@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] WIP: nixos/vagrant-virtualbox-image: init
Date: Sun, 18 Oct 2020 20:23:18 +0000
Message-ID: <76071.c711417023@nixpkgs.nixlore.dev>
In-Reply-To: <76071@nixpkgs.nixlore.dev>
References: <76071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76071#issuecomment-711417023
X-GitHub-Login: joseph-long
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To test:
```
cd
git clone --depth=1 https://github.com/NixOS/nixpkgs
cd ~/nixpkgs
git fetch --depth=1 origin pull/76071/head:vagrant-virtualbox-image
git checkout vagrant-virtualbox-image
nix-env -f https://github.com/zimbatm/nixos-generators/archive/vagrant-virtualbox.tar.gz -i
cd
vim ex.nix
```
`ex.nix`:
```nix
{ config, lib, pkgs, modulesPath, ... }:
{
  documentation.man.enable = false;
  documentation.nixos.enable = false;
  sound.enable = false;
}
```

```
NIX_PATH=nixpkgs=~/nixpkgs/ nixos-generate -f vagrant-virtualbox -c ex.nix
```

**Starting in Vagrant**

```
$ vagrant up
Bringing machine 'default' up with 'virtualbox' provider...
==> default: Box './dwn9q0skkayiq8jmjfi8a5vdiyrs8v16-virtualbox-vagrant.box' could not be found. Attempting to find and install...
    default: Box Provider: virtualbox
    default: Box Version: >= 0
==> default: Box file was not detected as metadata. Adding it directly...
==> default: Adding box './dwn9q0skkayiq8jmjfi8a5vdiyrs8v16-virtualbox-vagrant.box' (v0) for provider: virtualbox
    default: Unpacking necessary files from: file:///Users/josephlong/devel/dap_infrastructure/apphost/dwn9q0skkayiq8jmjfi8a5vdiyrs8v16-virtualbox-vagrant.box
==> default: Successfully added box './dwn9q0skkayiq8jmjfi8a5vdiyrs8v16-virtualbox-vagrant.box' (v0) for 'virtualbox'!
==> default: Importing base box './dwn9q0skkayiq8jmjfi8a5vdiyrs8v16-virtualbox-vagrant.box'...
==> default: Matching MAC address for NAT networking...
==> default: Setting the name of the VM: apphost_default_1603052536171_30324
==> default: Clearing any previously set network interfaces...
==> default: Preparing network interfaces based on configuration...
    default: Adapter 1: nat
==> default: Forwarding ports...
    default: 22 (guest) => 2222 (host) (adapter 1)
==> default: Booting VM...
There was an error while executing `VBoxManage`, a CLI used by Vagrant
for controlling VirtualBox. The command and stderr is shown below.

Command: ["startvm", "0ada89ef-4748-4756-b3b6-b449365884eb", "--type", "headless"]

Stderr: VBoxManage: error: Implementation of the USB 2.0 controller not found!
VBoxManage: error: Because the USB 2.0 controller state is part of the saved VM state, the VM cannot be started. To fix this problem, either install the 'Oracle VM VirtualBox Extension Pack' or disable USB 2.0 support in the VM settings.
VBoxManage: error: Note! This error could also mean that an incompatible version of the 'Oracle VM VirtualBox Extension Pack' is installed (VERR_NOT_FOUND)
VBoxManage: error: Details: code NS_ERROR_FAILURE (0x80004005), component ConsoleWrap, interface IConsole
```
