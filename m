From: "astrojhgu" <astrojhgu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enabling ntp sync conflict with nixos-rebuild build-vm #2362
Date: Mon, 20 Aug 2018 06:21:28 +0000
Message-ID: <45368@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45368
X-GitHub-Login: astrojhgu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I enabled ntp sync by
```
services.timesyncd.enable = true
```
in my configure.nix
then nixos-rebuild build-vm does not work. it complains

```
$> nixos-rebuild build-vm
building Nix...
building the system configuration...
error: The option `services.timesyncd.enable' has conflicting definitions, in `/etc/nixos/services.nix' and `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixos/modules/virtualisation/qemu-vm.nix'.
(use '--show-trace' to show detailed location information)
```

(
originally submitted the issue in [nix](https://github.com/NixOS/nix/issues/2362)
As is suggested by @peterhoeg [](https://github.com/NixOS/nix/issues/2362#issuecomment-414205343) I resubmit the issue here.
)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45368
