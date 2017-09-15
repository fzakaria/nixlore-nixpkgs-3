From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] valgrind: Fix darwin build
Date: Fri, 15 Sep 2017 19:52:12 +0000
Message-ID: <29254.c329884212@nixpkgs.nixlore.dev>
In-Reply-To: <29254@nixpkgs.nixlore.dev>
References: <29254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29254#issuecomment-329884212
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@knedlsepp Indeed, using the same versions of the sources is important for reproducibility and compatibility. We still support 10.10, even tho all of the hydra.org macs are running a more recent version. That's why we define [`MACOSX_DEPLOYMENT_TARGET=10.10`](https://github.com/NixOS/nixpkgs/blob/master/pkgs/stdenv/darwin/default.nix#L33) in the stdenv.

Getting rid of the impurity that looks at the kernel version of the build host is definitely the preferred solution. But we could bump the version of xnu if that doesn't break things for older versions of OSX.
