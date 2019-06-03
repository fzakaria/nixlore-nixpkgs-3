From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Using dockerTools for Julia 1.1 includes gfortran in image
Date: Mon, 03 Jun 2019 15:28:50 +0000
Message-ID: <62588.c498305706@nixpkgs.nixlore.dev>
In-Reply-To: <62588@nixpkgs.nixlore.dev>
References: <62588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/62588#issuecomment-498305706
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah yeah you need to do:

```
nix why-depends nixpkgs.julia_11 nixpkgs.gfortran.cc
```

But I suspect it's caused by this line:

https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/compilers/julia/shared.nix#L183
