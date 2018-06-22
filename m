From: "manveru" <manveru@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build docker image as part of a derivation
Date: Fri, 22 Jun 2018 08:54:21 +0000
Message-ID: <42064.c399372045@nixpkgs.nixlore.dev>
In-Reply-To: <42064@nixpkgs.nixlore.dev>
References: <42064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42064#issuecomment-399372045
X-GitHub-Login: manveru
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I assume this worked when your system was single user? The normal way to build docker images with nix is to use `dockerTools.buildImage`, otherwise how do you specify your `python:3.6-slim` input?

This should build an image for you:

    with import (fetchTarball {
      url = "https://github.com/nixos/nixpkgs/archive/a8c71037e041725d40fbf2f3047347b6833b1703.tar.gz";
      sha256 = "1z4cchcw7qgjhy0x6mnz7iqvpswc2nfjpdynxc54zpm66khfrjqw";
    }) {};
    let
      pythonImage = dockerTools.pullImage {
        imageName = "python";
        imageDigest = "sha256:ce4ea6b8cb8730d6a48b747037d0448b8151ea666d65f58e1b967147b0787734";
        sha256 = "0na3idj2g4zzg39h0g55wzwy2vpvbblfrw3iw1b1ybaqn6bvs6nz";
        finalImageTag = "3.6-slim";
      };
    in dockerTools.buildImage {
      name = "python-shell";
      fromImage = pythonImage;
      contents = [ bashInteractive shadow ];
      runAsRoot = ''
        #!${stdenv.shell}
        set -ex
        useradd -r -m -d /home/docker_user --gid 100 --uid 1000 docker_user
      '';

      config = {
        User = "docker_user";
        Cmd = "${bashInteractive}/bin/bash";
      };
    }

You can use it with `docker load -i /nix/store/kv7hqblz12ndmpkmlkm560mdx79j5k2c-docker-image-python-shell.tar.gz` and then `docker run --rm -ti python-shell:latest python --version`
