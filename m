From: "smatting" <smatting@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add nvidia_x11 as a dependency in Theano
Date: Thu, 12 Apr 2018 14:57:57 +0000
Message-ID: <38851.c380835698@nixpkgs.nixlore.dev>
In-Reply-To: <38851@nixpkgs.nixlore.dev>
References: <38851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38851#issuecomment-380835698
X-GitHub-Login: smatting
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have no means to test it, so I don't know.

As a comparison, `tensorflow` also seems to work only on linux:
```
  tensorflow = callPackage ../development/python-modules/tensorflow rec {
    cudaSupport = pkgs.config.cudaSupport or false;
    inherit (pkgs.linuxPackages) nvidia_x11;
    cudatoolkit = pkgs.cudatoolkit9;
    cudnn = pkgs.cudnn_cudatoolkit9;
  };
```
