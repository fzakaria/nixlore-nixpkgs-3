From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ghc-{8.2.2,8.4.2}: fixups mostly for 2-stage cross, musl
Date: Wed, 21 Mar 2018 22:29:47 +0000
Message-ID: <37598.c375117019@nixpkgs.nixlore.dev>
In-Reply-To: <37598@nixpkgs.nixlore.dev>
References: <37598@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37598#issuecomment-375117019
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since I put this together for someone on IRC, here's a command for turning hours of CPU time into a musl-based haskell "Hello World":
```
$ NIX_PATH=nixpkgs=https://github.com/dtzWill/nixpkgs/archive/feature/ghc-cross-musl.tar.gz nix-build '<nixpkgs>' --arg crossSystem '{config="x86_64-unknown-linux-musl";}' -A haskell.packages.ghc841.hello 
```
:grin:
