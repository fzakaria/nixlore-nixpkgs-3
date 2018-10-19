From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytorch-0.4.1 fails to build
Date: Fri, 19 Oct 2018 10:46:39 +0000
Message-ID: <48158.c431322995@nixpkgs.nixlore.dev>
In-Reply-To: <48158@nixpkgs.nixlore.dev>
References: <48158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48158#issuecomment-431322995
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is very odd that your initial command works for me without problems:
```
> nix --option sandbox false run "(with import <nixpkgs> {}; python3.withPackages (ps: [ ps.pytorchWithCuda ]))" -c python3
Python 3.6.6 (default, Jun 27 2018, 05:47:41) 
[GCC 7.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import torch
>>> torch.Tensor([1]).cuda()
tensor([1.], device='cuda:0')
>>> 
```
