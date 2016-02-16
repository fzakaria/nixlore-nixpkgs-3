From: "seagreen" <seagreen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: neovim: neomake plugin not building
Date: Tue, 16 Feb 2016 17:27:51 +0000
Message-ID: <13044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/13044
X-GitHub-Login: seagreen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Summary

The Neomake plugin for Neovim won't build on nixos-unstable.
## Details

NixOS version:

```
16.03.git.885acea (Emu)
```

Included in configuration.nix:

```
imports = [
  ./myvim.nix
];
```

In `myvim.nix` (if I remove the `{ name = "neomake"; }` line then everything builds fine:

```
{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    (neovim.override {
      configure = {
        vam = {

          pluginDictionaries = [

            { name = "neomake"; }

          ];
        };
      };
    })
  ];
}
```

Error message after `nixos-rebuild switch`:

```
building Nix...
building the system configuration...
these derivations will be built:
  /nix/store/k3yxl7xmp6mflc9lyh36sa4d2gppaw43-vimplugin-neomake-2016-01-21.drv
  /nix/store/3rhjjv3g5jw3jag59ak7gym7pi3915x0-vimrc.drv
  /nix/store/zq3mwsamly8mi2glypryfk3g42a2ld3l-neovim-0.1.1-configured.drv
  /nix/store/i2ji2i3zcqrkywscyi0c2m7m02y2ysrb-system-path.drv
  /nix/store/wh1cplmcy9618a1ir42cifmc3wgaasxs-system-crontab.drv
  /nix/store/1dnrx911h1ly93bybiinvsvhcmd66jms-crontabs.drv
  /nix/store/2qisdc51ww1ips05p68xivz1sz3j5ml1-dbus-conf.drv
  /nix/store/8s1385czmd2dqla2y0scdgyzs0jppgks-unit-polkit.service.drv
  /nix/store/rdkbgy1mh94bx3cc78q7bff0nqaxk2pq-unit-dbus.service.drv
  /nix/store/x5d9lzk63nqps0ycivwrg8i70v77lk3b-system-units.drv
  /nix/store/8k2zikmlz1q2w9a0y7ah605pivc18jm2-etc.drv
  /nix/store/jn9a0cl4jphps3skanmz2zyy5c2yjqsp-nixos-system-nivian-16.03.git.885acea.drv
building path(s) ‘/nix/store/siv5znbzqx4dia582ags61gga6irhih5-vimplugin-neomake-2016-01-21’
unpacking sources
unpacking source archive /nix/store/d308cx1nxq5avrwwvja1nbbm69dyyi2w-neomake-e0fa234
source root is neomake-e0fa234
setting SOURCE_DATE_EPOCH to timestamp 1455643492 of file neomake-e0fa234/plugin/neomake.vim
warning: file neomake-e0fa234/plugin/neomake.vim may be generated; SOURCE_DATE_EPOCH may be non-deterministic
patching sources
configuring
building
installing
builder for ‘/nix/store/k3yxl7xmp6mflc9lyh36sa4d2gppaw43-vimplugin-neomake-2016-01-21.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/3rhjjv3g5jw3jag59ak7gym7pi3915x0-vimrc.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/zq3mwsamly8mi2glypryfk3g42a2ld3l-neovim-0.1.1-configured.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/i2ji2i3zcqrkywscyi0c2m7m02y2ysrb-system-path.drv’: 1 dependencies couldn't be built
cannot build derivation ‘/nix/store/jn9a0cl4jphps3skanmz2zyy5c2yjqsp-nixos-system-nivian-16.03.git.885acea.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/jn9a0cl4jphps3skanmz2zyy5c2yjqsp-nixos-system-nivian-16.03.git.885acea.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/13044
