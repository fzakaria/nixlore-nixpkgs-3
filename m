From: "rdesfo" <rdesfo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: docker doesn't use apparmor when enabled
Date: Thu, 23 Feb 2017 02:47:29 +0000
Message-ID: <22953.c281876477@nixpkgs.nixlore.dev>
In-Reply-To: <22953@nixpkgs.nixlore.dev>
References: <22953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22953#issuecomment-281876477
X-GitHub-Login: rdesfo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated the [docker Nix expression](https://github.com/rdesfo/nixpkgs/commit/630d3c4ebe30fe8c70a25f4b2790fbe31ac67b76), but I haven't been able to build it (tried following [nixpkgs manual](https://nixos.org/nixpkgs/manual/#idm140737318505680))
``` bash
$ nix-env -i docker -f /home/ryan/src/nixpkgs
installing ‘docker-1.13.1’
error: cannot coerce a set to a string, at /home/ryan/src/nixpkgs/pkgs/applications/virtualization/docker/default.nix:13:3
(use ‘--show-trace’ to show detailed location information)
```
``` bash
$ nix-build -A docker pkgs/applications/virtualization/docker/default.nix
error: cannot auto-call a function that has an argument without a default value (‘stdenv’)
```
``` bash
$ nix-build -A docker pkgs/applications/virtualization/docker/default.nix --arg stdenv "(import <nixpkgs> {}).stdenv" --arg lib "(import <nixpkgs> {}).lib" --arg fetchFromGitHub "(import <nixpkgs> {}).fetchFromGitHub" --arg makeWrapper "(import <nixpkgs> {}).makeWrapper" --arg pkgconfig "(import <nixpkgs> {}).pkgconfig" --arg go-md2man "(import <nixpkgs> {}).go-md2man" --arg go "(import <nixpkgs> {}).go" --arg containerd "(import <nixpkgs> {}).containerd" --arg runc "(import <nixpkgs> {}).runc" --arg docker-proxy "(import <nixpkgs> {}).docker-proxy" --arg tini "(import <nixpkgs> {}).tini" --arg sqlite "(import <nixpkgs> {}).sqlite" --arg iproute "(import <nixpkgs> {}).iproute" --arg bridge-utils "(import <nixpkgs> {}).bridge-utils" --arg devicemapper "(import <nixpkgs> {}).devicemapper" --arg systemd "(import <nixpkgs> {}).systemd" --arg btrfs-progs "(import <nixpkgs> {}).btrfs-progs" --arg iptables "(import <nixpkgs> {}).iptables" --arg e2fsprogs "(import <nixpkgs> {}).e2fsprogs" --arg xz "(import <nixpkgs> {}).xz" --arg utillinux "(import <nixpkgs> {}).utillinux" --arg xfsprogs "(import <nixpkgs> {}).xfsprogs" --arg procps "(import <nixpkgs> {}).procps"
error: attribute ‘docker’ in selection path ‘docker’ not found
```
Any advise would be greatly appreciated 😄
