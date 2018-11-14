From: "dingxiangfei2009" <dingxiangfei2009@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Use closureInfo for building system tarballs and Docker container
Date: Wed, 14 Nov 2018 04:53:06 +0000
Message-ID: <49855.c438536985@nixpkgs.nixlore.dev>
In-Reply-To: <49855@nixpkgs.nixlore.dev>
References: <49855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49855#issuecomment-438536985
X-GitHub-Login: dingxiangfei2009
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nlewo
Here is how I tested this.
`default.nix`:
```
let
  nixos = import <nixpkgs/nixos> {
    configuration = ./configuration.nix;
    system = "x86_64-linux";
  };
in
nixos.config.system.build.tarball
```
`configuration.nix`:
```
{ pkgs, config, lib, ... }:
{
  imports = [
    <nixpkgs/nixos/modules/virtualisation/docker-image.nix>
    <nixpkgs/nixos/modules/installer/cd-dvd/channel.nix>
  ];

  documentation.doc.enable = false;

  environment.systemPackages = with pkgs; [
    bashInteractive
    cacert
    nix
  ];
}
```
Then running `nix-build` against `default.nix` gives you a tarball.
To load into `docker`, run `docker import result/tarball/nixos-system-*.tar.xz nixos-docker`.
If you do `docker run --privileged -it nixos-docker /init`, you will see `systemd` starting up.
Then you can log into this container through `docker exec -it <container-name> /run/current-system/sw/bin/bash`.

CD/DVD builds are still working. In fact, currently only the Docker profile uses `make-system-tarball`. :open_mouth:
