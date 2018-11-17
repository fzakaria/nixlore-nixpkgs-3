From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia 1.0.1 PyPlot module compile fails: UndefVarError: v not defined
Date: Sat, 17 Nov 2018 14:39:05 +0000
Message-ID: <50415.c439621922@nixpkgs.nixlore.dev>
In-Reply-To: <50415@nixpkgs.nixlore.dev>
References: <50415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50415#issuecomment-439621922
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Running this exact series of commands

What exact series of commands?

Maybe try with
```bash
nix-shell -p julia_10 'python.withPackages (p: [ p.matplotlib ])' curl --pure --run julia -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/b8bb8638f3230097c03c88c06d05f3767f4c3d88.tar.gz
```
