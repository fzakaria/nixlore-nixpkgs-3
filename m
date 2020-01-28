From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dockerTools.buildImage: chokes on large images
Date: Tue, 28 Jan 2020 18:23:36 +0000
Message-ID: <78720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78720
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

I cannot use images from docker hub that are over 1GB. 

I think the problem is that `vmTools.runInLinuxVM` does not have enough space. I think we need to change https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/docker/default.nix#L159 so that users can pass `diskSize` in to buildImage as an argument. `diskSize` is specitied multiple times in this file and does not appear to derive from the same variable. Changing default to 5GB seems reasonable as well.

**To Reproduce**
Eg for the below:
```nix
let
  pkgs = import ./nixpkgs.nix;
  python-env = pkgs.python3.buildEnv.override {
    extraLibs = with pkgs.python3Packages; [
      pytorch
    ];
  };

  # generate with:
  # > nix-prefetch-docker 10.2-cudnn7-runtime-ubuntu18.04
  cudaImage = pkgs.dockerTools.pullImage {
    imageName = "nvidia/cuda";
    imageDigest = "sha256:a3c7a33d2cf7daddea491862499e47828808debf07f26cb18893a9410e3d72a0";
    sha256 = "1d2kbcbbj6a596b4kj6jg8yaqfyr1dcshz1dsq7kp09nggq4cc2n";
    finalImageName = "nvidia/cuda";
    finalImageTag = "10.2-cudnn7-runtime-ubuntu18.04";
  };

in
pkgs.dockerTools.buildImage {
  name = "pytorch"; 
  fromImage = cudaImage;
  contents = python-env;
  runAsRoot = '' 
    #!${pkgs.runtimeShell}
    mkdir -p /data
  '';
  config = { 

    Cmd = [ "/bin/python" ];
    WorkingDir = "/data";
    Volumes = {
      "/data" = {};
    };
  };
}
```
Maintainer information:
@grahamc @nlewo

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78720
