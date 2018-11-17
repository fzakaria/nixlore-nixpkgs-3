From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia 1.0.1 PyPlot module compile fails: UndefVarError: v not defined
Date: Sat, 17 Nov 2018 14:54:35 +0000
Message-ID: <50415.c439622941@nixpkgs.nixlore.dev>
In-Reply-To: <50415@nixpkgs.nixlore.dev>
References: <50415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50415#issuecomment-439622941
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The exact series of commands as in:

```julia
using Pkg
Pkg.add("PyPlot")
using PyPlot
n=0:1:10; x=cos.(pi*n/10); y=acos.(x*1/10)
plot(x,y)
```

> Actually, use python3 instead, python2 fails for some reason:

Yeah Julia's PyPlot doesn't use Python 2.
