From: "juliendehos" <juliendehos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pytorch-0.4.1 fails to build
Date: Fri, 19 Oct 2018 15:00:01 +0000
Message-ID: <48158.c431392777@nixpkgs.nixlore.dev>
In-Reply-To: <48158@nixpkgs.nixlore.dev>
References: <48158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48158#issuecomment-431392777
X-GitHub-Login: juliendehos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, I get lost in the different configurations that I tried.
```
nix --option sandbox false run "(with import <nixpkgs> {}; python3.withPackages (ps: [ ps.pytorchWithCuda ]))"
```
with `cudaSupport=true` works fine.
Thanks.
