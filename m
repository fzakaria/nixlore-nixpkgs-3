From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: dockertools.buildImage: better support for nvidia-docker containers
Date: Thu, 05 Nov 2026 06:31:46 +0000
Message-ID: <78739.c6651443030@nixpkgs.nixlore.dev>
In-Reply-To: <78739@nixpkgs.nixlore.dev>
References: <78739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78739#issuecomment-6651443030
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this seems to work now, at least on podman

```bash
$ cat images.nix 
let
  pkgs = import ./. { };
  base = pkgs.dockerTools.buildImage {
    name = "nvidia-base";
    tag = "1";
    copyToRoot = [ pkgs.bashInteractive pkgs.coreutils ];
    config.Env = [
      "NVIDIA_VISIBLE_DEVICES=all"
      "NVIDIA_DRIVER_CAPABILITIES=compute,utility"
      "LD_LIBRARY_PATH=/usr/lib64"
      "PATH=/usr/bin:/bin"
    ];
  };
in
{
  inherit base;
  child = pkgs.dockerTools.buildImage {
    name = "nvidia-child";
    tag = "1";
    fromImage = base;
    config.Cmd = [ "/bin/bash" ];
  };
}

$ podman load -i $(nix-build --no-out-link images.nix -A child)
Getting image source signatures
Copying blob be34169d0aa1 done   | 
Copying blob 1b4a6a1ebc73 done   | 
Copying config d7d0d4a920 done   | 
Writing manifest to image destination
Loaded image: localhost/nvidia-child:1

$ podman inspect --format '{{.Config.Env}}' localhost/nvidia-child:1
[NVIDIA_VISIBLE_DEVICES=all NVIDIA_DRIVER_CAPABILITIES=compute,utility LD_LIBRARY_PATH=/usr/lib64 PATH=/usr/bin:/bin]

$ podman run --rm --device nvidia.com/gpu=all localhost/nvidia-child:1 nvidia-smi -L
GPU 0: NVIDIA RTX 4000 SFF Ada Generation (UUID: GPU-37037c3f-65c8-ec4d-24a9-420204ad8026)
```

```bash
$ cat torch-image.nix 
let
  pkgs = import ./. { config = { allowUnfree = true; cudaSupport = true; }; };
  python = pkgs.python3.withPackages (ps: [ (ps.torch.override { useStaticNccl = true; }) ps.numpy ]);
in
pkgs.dockerTools.streamLayeredImage {
  name = "torch-gpu";
  tag = "1";
  contents = [ python pkgs.bashInteractive pkgs.coreutils ];
  maxLayers = 2;
  config.Cmd = [ "/bin/bash" ];
}

$ $(nix-build --no-out-link torch-image.nix) | podman load
[...]
Getting image source signatures
Copying blob e407f11c8ba2 done   | 
Copying blob 561fae995317 done   | 
Copying config 355e5a90f6 done   | 
Writing manifest to image destination
Loaded image: localhost/torch-gpu:1

$ podman run --rm --device nvidia.com/gpu=all localhost/torch-gpu:1 python3 -c 'import torch; print(torch.cuda.is_available(), torch.cuda.get_device_name(0))'
True NVIDIA RTX 4000 SFF Ada Generation
```
