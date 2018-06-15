From: "samuelrivas" <samuelrivas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build docker image as part of a derivation
Date: Fri, 15 Jun 2018 09:20:57 +0000
Message-ID: <42064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42064
X-GitHub-Login: samuelrivas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

This may be not a nix-proper way of doing it, but I have some derivations that build docker images, that are then used by the scripts that are part of the derivation. That used to work but seems to have broken in some update.

The problem seems to be that the build users cannot connect to the docker daemon. I get 

    time="2018-06-15T08:54:54Z" level=error msg="failed to dial gRPC: cannot connect to the Docker daemon. Is 'docker daemon' running on this host?: dial unix /var/run/docker.sock: connect: permission denied"

Is there a proper way to solve this? I guess I could add all the nixbld users to the docker group, but that seems hacky, unless there is a clean way of doing that in nixos' configuration file.

### Steps to reproduce
 
Create a Dockerfile, for example like this:

    FROM python:3.6-slim

    ARG uid=1000
    ARG gid=100
    ARG user_name=docker_user

    RUN useradd -r -m -d /home/$user_name --gid $gid --uid $uid $user_name
    CMD /bin/bash

And a derivation like this

    {
      docker,
      stdenv,
    }:

    stdenv.mkDerivation rec {

      name = "generic-python-env";
      src = ./../src;

      buildInputs = [
        docker
      ];

      installPhase = ''
        mkdir -p "$out/bin"
        mkdir -p "$out/etc"

        cp "$src/Dockerfile" "$out"
        cp "$src/Makefile" "$out"
      '';
    }

And a Makefile like this

    all: Dockerfile
    	whoami
    	docker build --rm -t test .

Put everything in their right places and try to build with `nix-build`, and you should get:

    whoami
    nixbld1
    docker build --rm -t test .
    time="2018-06-15T09:14:57Z" level=error msg="failed to dial gRPC: cannot connect to the Docker daemon. Is 'docker daemon' running on this host?: dial unix /var/run/docker.sock: connect: permission denied"

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.46, NixOS, 18.03.132545.c40fdcd26c2 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - channels(samuel): `""`
 - channels(root): `"nixos-18.03.132545.c40fdcd26c2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42064
