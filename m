From: "Wulfsta" <Wulfsta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] init meshio at 4.0.12 and init pygmsh at 6.1.1
Date: Sat, 02 May 2020 08:27:10 +0000
Message-ID: <86518.c622865874@nixpkgs.nixlore.dev>
In-Reply-To: <86518@nixpkgs.nixlore.dev>
References: <86518@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86518#issuecomment-622865874
X-GitHub-Login: Wulfsta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`gmsh` should be a runtime dependency of this package, but regardless of which of [these](https://nixos.org/nixpkgs/manual/#ssec-stdenv-dependencies) I add it to, 
```
nix-shell -I nixpkgs=../nixpkgs -p 'python3.withPackages(ps: with ps; [ pygmsh pytest ])' --run pytest
```
seems to fail whereas 
```
nix-shell -I nixpkgs=../nixpkgs -p 'python3.withPackages(ps: with ps; [ pygmsh pytest ])' gmsh --run pytest
``` 
passes all tests. How do I include this as a runtime dependency?
