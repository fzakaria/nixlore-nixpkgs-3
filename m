From: "stites" <stites@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytorch and torchvision conflict when building with cuda support
Date: Wed, 29 May 2019 20:30:24 +0000
Message-ID: <62230.c497097445@nixpkgs.nixlore.dev>
In-Reply-To: <62230@nixpkgs.nixlore.dev>
References: <62230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62230#issuecomment-497097445
X-GitHub-Login: stites
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh! This is just because I didn't override my `torchvision` package with the new `pytorch`!
the following fixes this:
```nix
environment.systemPackages = with pkgs; [
  (unstable.python36.withPackages (ps: with ps;
    let
      mypytorch = pytorch.override {
        cudaSupport = true;
        cudatoolkit = pkgs.cudatoolkit_10;
        cudnn = pkgs.cudnn_cudatoolkit_10;
      };
      mytorchvision = torchvision.override { pytorch = mypytorch; };
    in [ mypytorch mytorchvision ]))
];
```
