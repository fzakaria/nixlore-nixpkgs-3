From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia 1.0.1 PyPlot module compile fails: UndefVarError: v not defined
Date: Sat, 17 Nov 2018 14:41:49 +0000
Message-ID: <50415.c439622121@nixpkgs.nixlore.dev>
In-Reply-To: <50415@nixpkgs.nixlore.dev>
References: <50415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50415#issuecomment-439622121
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually, use python3 instead, python2 fails for some reason:
```bash
nix-shell -p julia_10 'python3.withPackages (p: [ p.matplotlib ])' curl --pure --run julia -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/b8bb8638f3230097c03c88c06d05f3767f4c3d88.tar.gz
```
