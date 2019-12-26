From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fenics fails to install on current unstable as of Dec 18 2019
Date: Thu, 26 Dec 2019 22:55:10 +0000
Message-ID: <75886.c569146201@nixpkgs.nixlore.dev>
In-Reply-To: <75886@nixpkgs.nixlore.dev>
References: <75886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75886#issuecomment-569146201
X-GitHub-Login: knedlsepp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@rht @jamtrott Did try upgrading (and actually fixing stuff on Linux): https://github.com/NixOS/nixpkgs/compare/master...knedlsepp:bump-fenics. Got most of it building (some things are known issues, e.g. incompatibility with newer pytest versions). I'm however still having trouble running a simple example, which crashes with a segmentation fault:
```python
from fenics import *

mesh = UnitSquareMesh(8, 8)
V = FunctionSpace(mesh, 'P', 1)

u_D = Expression('1 + x[0]*x[0] + 2*x[1]*x[1]', degree=2)

def boundary(x, on_boundary):
    return on_boundary

bc = DirichletBC(V, u_D, boundary)

u = TrialFunction(V)
v = TestFunction(V)
f = Constant(-6.0)
a = dot(grad(u), grad(v))*dx
L = f*v*dx

u = Function(V)
solve(a == L, u, bc)
```
Any help welcome. (Currently thinking that there different versions of openBLAS in the closure, openblasCompat from numpy and openblas from suitesparse)
