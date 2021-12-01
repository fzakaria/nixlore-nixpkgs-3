From: "AdsonCicilioti" <AdsonCicilioti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blender's GPU support
Date: Wed, 01 Dec 2021 11:13:57 +0000
Message-ID: <7582.c983537050@nixpkgs.nixlore.dev>
In-Reply-To: <7582@nixpkgs.nixlore.dev>
References: <7582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7582#issuecomment-983537050
X-GitHub-Login: AdsonCicilioti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Today, in 2021, I can't use Blender on NixOs with GPU / Cuda support.

NVIDIA drivers installed correctly, cudatoolkit too. Kernel modules (nvidia, nvidia_uvm, etc).

In Arch, this is all it takes to Work with cuda.

EDIT:
Using the @codyopel  solution, works now

> If you are overriding it via `configuration.nix` you can use something like:
> 
> ```nix
> { config, pkgs, ... }:
> {
>   nixpkgs.config.packageOverrides = self : rec {
>     blender = self.blender.override {
>       cudaSupport = true;
>     };
>   };
> }
> ```
