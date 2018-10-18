From: "juliendehos" <juliendehos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytorch-0.4.1 fails to build
Date: Thu, 18 Oct 2018 20:11:49 +0000
Message-ID: <48158.c431145804@nixpkgs.nixlore.dev>
In-Reply-To: <48158@nixpkgs.nixlore.dev>
References: <48158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48158#issuecomment-431145804
X-GitHub-Login: juliendehos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding cudnn solved the problem. :champagne:
```
nix --option sandbox false run "(with import <nixpkgs> {}; python3.withPackages (ps: [ cudnn ps.pytorchWithCuda ]))"
```
