From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: error: while setting up the build environment: getting attributes of path '/etc/hosts': Permission denied
Date: Wed, 18 Jul 2018 20:15:44 +0000
Message-ID: <41651.c406060039@nixpkgs.nixlore.dev>
In-Reply-To: <41651@nixpkgs.nixlore.dev>
References: <41651@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41651#issuecomment-406060039
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ryantm Thanks, but unfortunately that doesn't tell us much:
```
nixos-rebuild test --show-trace -I nixos-config=/home/bart/test.nix -I nixpkgs=$NIXPKGS                                                                                                  
```
```
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
building Nix...
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
building the system configuration...
warning: Nix search path entry '$HOME/.nix-defexpr/channels' does not exist, ignoring
trace: warning: You don't have `system.nixos.stateVersion` explicitly set. Expect things to break.
these derivations will be built:
  /nix/store/nsalgsff163hzh63nqd6h9q916w06x0g-source.drv
  /nix/store/3n7hzab254q4mq65ly9593mj68v4aqj8-ir.lv2-1.2.4.drv
  /nix/store/ahhcn3scpzwwvs6ddfd64hwxir4ibfa3-system-path.drv
  /nix/store/2pidp87ir57gvhq3hl7qgrswwpa1c6nl-dbus-1.drv
  /nix/store/5hdw4znjv9nh7pppsrzndl4y04rhk564-unit-polkit.service.drv
  /nix/store/6i1bhbv7n8xy1mb9z5n58ij1868ny37r-unit-systemd-fsck-.service.drv
  /nix/store/lzviz5pkyfb3msnk5f2lncd17c5b3s88-unit-dbus.service.drv
  /nix/store/lpskpfrrsw2dmjfvzibxh9ilrff00mv0-system-units.drv
  /nix/store/46f6sgdck8j0498qnblyg2h4iiq6pig8-unit-dbus.service.drv
  /nix/store/wmqmzspnp4lhx1b8cmfp5khim56h4dqd-user-units.drv
  /nix/store/3jp4w9dnnir6fpyxl4d2fcay80gd7gsj-etc.drv
  /nix/store/0byxkzclx6a6h44a9vkwkv4jkc68c1dh-nixos-system-nixos-18.09.git.dae9cf6.drv
error: while setting up the build environment: getting attributes of path '/etc/hosts': Permission denied
```
