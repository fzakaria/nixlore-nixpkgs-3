From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockertools.buildImage: better support for nvidia-docker containers
Date: Wed, 29 Jan 2020 00:11:47 +0000
Message-ID: <78739@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78739
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
A clear and concise description of what the bug is.

**To Reproduce**
First, observe that this works:
`nvidia-docker run -it --rm nvcr.io/nvidia/pytorch@sha256:ab17c2521e4164e331976ca7d138614f8d20133ebfa4118032c48d897d96e052 nvidia-smi`

Now make `buildPytorchNvidia.nix`:
```
let
  # pkgs = import ./nixpkgs.nix;
  pkgs = import <nixpkgs> {};

  # generate with:
  # > nix-prefetch-docker nvcr.io/nvidia/pytorch 20.01-py3
  cudaImage = pkgs.dockerTools.pullImage {
    imageName = "nvcr.io/nvidia/pytorch";
    imageDigest = "sha256:ab17c2521e4164e331976ca7d138614f8d20133ebfa4118032c48d897d96e052";
    sha256 = "1fm1mm7pw0zwi9ai8yxb5151lxzkrslyv8206vifvhp8866z6gsq";
    finalImageName = "nvcr.io/nvidia/pytorch";
    finalImageTag = "20.01-py3";
  };

in
pkgs.dockerTools.buildImage {
  name = "pytorch"; 
  fromImage = cudaImage;
  created = "now";
  diskSize = 1024*20;
  runAsRoot = '' 
    #!${pkgs.runtimeShell}
    mkdir -p /data
  '';
  config = { 

    Cmd = [ "/bin/bash" ];
    WorkingDir = "/data";
    Volumes = {
      "/data" = {};
    };
  };
}
```
Build:
```
> nix-build nix/buildPytorchNvidia.nix
/nix/store/f5vksap1acd204a1k2zkk3n5kng2bnbm-docker-image-pytorch.tar.gz
> docker load -i /nix/store/f5vksap1acd204a1k2zkk3n5kng2bnbm-docker-image-pytorch.tar.gz
> docker images
REPOSITORY          TAG                                IMAGE ID            CREATED             SIZE
pytorch             f5vksap1acd204a1k2zkk3n5kng2bnbm   bf121f2ccc1f        38 minutes ago      9.12GB
> nvidia-docker run -it --rm bf121f2ccc1f nvidia-smi
/nix/store/ldcg8fsfv59pdn33dhwchmbrf2vaas9d-docker-19.03.5/libexec/docker/docker: Error response from daemon: OCI runtime create failed: container_linux.go:344: starting container process caused "exec: \"nvidia-smi\": executable file not found in $PATH": unknown.
```
**Expected behavior**
The `nvidia-smi` executable should work as it does in the base image, but `dockerTools.buildImage` breaks it.

Maintainer information:
Perhaps @averelld may have thoughts given the excellent https://github.com/NixOS/nixpkgs/pull/51733

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78739
