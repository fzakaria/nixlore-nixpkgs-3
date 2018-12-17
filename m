From: "TvoroG" <TvoroG@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VirtualBox: Kernel driver not installed
Date: Mon, 17 Dec 2018 08:12:48 +0000
Message-ID: <52429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/52429
X-GitHub-Login: TvoroG
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When I'm trying to run virtualbox machine, it shows window with following message:
```
Kernel driver not installed (rc=-1908)

The VirtualBox Linux kernel driver (vboxdrv) is either not loaded or there is a permission problem with /dev/vboxdrv. Please reinstall the kernel module by executing

'/sbin/vboxconfig'

as root.

where: suplibOsInit what: 3 VERR_VM_DRIVER_NOT_INSTALLED (-1908) - The support driver is not installed. On linux, open returned ENOENT.
```
```
$ lsmod | grep vbox
<empty>
```
### Steps to reproduce
`/etc/nix/configuration.nix`:
```
virtualisation.virtualbox.host.enable = true;
virtualisation.virtualbox.guest.enable = true;
nixpkgs.config.virtualbox.enableExtensionPack = true;

users.extraUsers.user = {
    extraGroups = [ ... "vboxusers" ... ]
}
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.05 MiB download, 0.28 MiB unpacked):
  /nix/store/g1nyxagqjx4j30briplk9ad94lh5ddcf-bash-interactive-4.4-p23-dev
copying path '/nix/store/g1nyxagqjx4j30briplk9ad94lh5ddcf-bash-interactive-4.4-p23-dev' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.63, NixOS, 19.03.git.44b02b5 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - nixpkgs: `/home/user/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/52429
