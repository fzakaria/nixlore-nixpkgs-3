From: "ck3d" <ck3d@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: module kernel_config uses removed attribute option
Date: Thu, 07 Feb 2019 21:26:27 +0000
Message-ID: <55415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55415
X-GitHub-Login: ck3d
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
With PR #54637 the attribute option was removed. The module nixos/modules/system/boot/kernel_config.nix still uses that attribute.
That module is used to set custom kernel configuration via overriding structuredExtraConfig.

### Steps to reproduce
Example nix expression
```
mylinux = pkgs.linuxPackages.kernel.override {
  structuredExtraConfig.SND = "n";
};
```
```
$ nix-build -A mylinux
error: The option value `settings.SND' in `<unknown-file>' is not of type `submodule'.
(use '--show-trace' to show detailed location information)
```
## Technical details

 - system: `"aarch64-linux"`
 - host os: `Linux 4.20.3, NixOS, 19.03pre166987.bc41317e243 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.03pre168320.2d6f84c1090"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55415
