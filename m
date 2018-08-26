From: "baracoder" <baracoder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11_beta: reinit at 410.57
Date: Sun, 26 Aug 2018 23:23:28 +0000
Message-ID: <45030.c416080571@nixpkgs.nixlore.dev>
In-Reply-To: <45030@nixpkgs.nixlore.dev>
References: <45030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45030#issuecomment-416080571
X-GitHub-Login: baracoder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would like to try out the changes from this branch on my system but I am not able to get the configuration of my system right. I also fail to find any information on how to achieve this, so excuse me for asking here. What is the proper way to apply this to my system?

I have tried so far in the `configuration.nix`file:
```
{ config, pkgs, ... }:                                                                                                                                                                        
let
  nvidia_beta_tar = fetchTarball https://github.com/eadwu/nixpkgs/archive/nvidia_x11_beta/396.51.tar.gz;
  nvidia_beta = import nvidia_beta_tar { config.allowUnfree = true; };
in
{
  imports = [
    (nvidia_beta_tar + "/nixos/modules/hardware/video/nvidia.nix")
    # ...
  ];
  disabledModules = [
    "hardware/video/nvidia.nix"
  ];

  # ...
  nixpkgs.config.packageOverrides = super: let self = super.pkgs; in {
    linuxPackages = super.linuxPackages // {
      nvidia_x11_beta = nvidia_beta.pkgs.linuxPackages.nvidia_x11_beta;
      nvidia_x11 = nvidia_beta.pkgs.linuxPackages.nvidia_x11_beta;
    };
  };
  services.xserver.videoDrivers = [ "nvidiaBeta" ];
  # ...
}
```
But it seams not to be enough.
