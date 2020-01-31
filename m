From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockertools.buildImage: better support for nvidia-docker containers
Date: Fri, 31 Jan 2020 00:08:00 +0000
Message-ID: <78739.c580520555@nixpkgs.nixlore.dev>
In-Reply-To: <78739@nixpkgs.nixlore.dev>
References: <78739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78739#issuecomment-580520555
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

figured it out thanks to careful reading of https://github.com/NixOS/nixpkgs/pull/51733.
```
> nvidia-docker run --env NVIDIA_DRIVER_CAPABILITIES='compute,utility' --env NVIDIA_VISIBLE_DEVICES=all -it --rm  --gpus all 78499cf5c68b /bin/sh
# export LD_LIBRARY_PATH=/usr/lib/x86_64-linux-gnu/
# python -c "import torch; print(torch.cuda.is_available())"
True
```
It'd be nice to bake this into buildImage, perhaps under `enableNvidia = true;` or similar

Edit: here's the full info for posterity, using FROM:scratch. Note the change to LD_LIBRARY_PATH
default.nix:
```nix
let
  # note need config/overlay for building pytorch with CUDA
  # so take this as almost-runnable
  pkgs = import <nixpkgs> {};
  python-env = pkgs.python3.buildEnv.override {
    extraLibs = with pkgs.python3Packages; [
      pytorch
    ];
  };
in
pkgs.dockerTools.buildImage {
  name = "pytorchScratch"; 
  tag = "0.0.2";
  contents = python-env;
  diskSize = 1024*20;
  runAsRoot = '' 
    #!${pkgs.runtimeShell}
    mkdir -p /tmp
  '';

  config = { 
    Cmd = [ "/bin/bash" ];
  };
}
```
Then:
```
> nix-build
> docker load -i result
> docker images
> nvidia-docker run --env LD_LIBRARY_PATH=/usr/lib64 --env NVIDIA_DRIVER_CAPABILITIES='compute,utility' --env NVIDIA_VISIBLE_DEVICES=all -it --rm  --gpus all 34f097a56fe7 python -c "import torch; print(torch.cuda.is_available())"
True
```
