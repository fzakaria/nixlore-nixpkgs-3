From: "rejsmont" <rejsmont@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Run NixOS inside LXC container on Ubuntu 14.04 as host
Date: Tue, 06 Mar 2018 10:59:13 +0000
Message-ID: <9735.c370744499@nixpkgs.nixlore.dev>
In-Reply-To: <9735@nixpkgs.nixlore.dev>
References: <9735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9735#issuecomment-370744499
X-GitHub-Login: rejsmont
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested nixos with LXD 2.21 recently and it runs really well. To create nixos container do the following:

1) create rootfs image from any system running nixOS:
```
nix-build -E '(import <nixpkgs/nixos/release.nix> {}).containerTarball.x86_64-linux'
```
2) create lxd image metadata:
 - templates/hostname.tpl:
```
{{ container.name }}
```
 - metadata.yaml:
```
architecture: "x86_64"
creation_date: 1519291500
properties:
    architecture: "x86_64"
    description: "NixOS 17.09"
    os: "nixos"
    release: "17.09"
templates:
    /etc/hostname:
        when:
            - create
            - copy
        template: hostname.tpl
```
3) create image and rootfs tarbals:
```
tar -zcvf ../nixos-system-x86_64-linux.tar.gz *
xzcat ../nixos-system-x86_64-linux.tar.xz | gzip > ../nixos-system-x86_64-linux.tar.gz.root
```
4) import image to lxd:
```
lxc image import ./nixos-system-x86_64-linux.tar.gz ./nixos-system-x86_64-linux.tar.gz.root --alias nixos-17.09
```
5) create default-nix LXD profile
```
config:
  raw.lxc: |-
    lxc.init_cmd = /init
    lxc.aa_allow_incomplete = 1
description: Default LXD profile for NixOS
devices:
  eth0:
    nictype: bridged
    parent: lxdbr0
    type: nic
  root:
    path: /
    pool: default
    type: disk
name: default-nix
```
6) create your first NixOS container and have fun:
```
lxc launch -p default-nix nixos-17.09 nixos-first
lxc exec nixos-first -- /bin/sh -l
```
