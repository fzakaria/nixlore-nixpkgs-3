From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Julia 1.0.1 PyPlot module compile fails: UndefVarError: v not defined
Date: Thu, 15 Nov 2018 17:30:44 +0000
Message-ID: <50415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50415
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Presently, under Julia 1.0.1, PyPlot's PyCall module fails to compile with the error:

```julia
julia> Pkg.build("PyCall")
  Building Conda ─→ `~/.julia/packages/Conda/uQitS/deps/build.log`
  Building PyCall → `~/.julia/packages/PyCall/0jMpb/deps/build.log`
┌ Error: Error building `PyCall`: 
│ ERROR: LoadError: UndefVarError: v not defined
│ Stacktrace:
│  [1] find_libpython(::String) at /home/fusion809/.julia/packages/PyCall/0jMpb/deps/build.jl:101
│  [2] top-level scope at logging.jl:313
│  [3] top-level scope at /home/fusion809/.julia/packages/PyCall/0jMpb/deps/build.jl:170
│  [4] include at ./boot.jl:317 [inlined]
│  [5] include_relative(::Module, ::String) at ./loading.jl:1041
│  [6] include(::Module, ::String) at ./sysimg.jl:29
│  [7] include(::String) at ./client.jl:388
│  [8] top-level scope at none:0
│ in expression starting at /home/fusion809/.julia/packages/PyCall/0jMpb/deps/build.jl:144
└ @ Pkg.Operations /build/source/usr/share/julia/stdlib/v1.0/Pkg/src/Operations.jl:1069
```

### Steps to reproduce
On Arch Linux or openSUSE Tumbleweed install Nix (using the official install script), then clear ~/.julia (if it exists) and run:

```bash
$ nix-env -i julia
```

then in Julia run:

```julia
julia> using Pkg
julia> Pkg.add("PyPlot")
```

## Technical details

`nix-shell -p nix-info --run "nix-info -m"` returns, on Arch Linux:

```bash
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.2-arch1-1-ARCH, Arch Linux, noversion`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.1.3`
 - channels(fusion809): `"nixpkgs-19.03pre158225.fccfc775d11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/fusion809/channels/nixpkgs`
```

Other packages (e.g. Firefox) seem to work fine so I don't think my set up is to blame.

(I have significantly edited this comment, due to my narrowing down the problem, plus I felt this first comment should accurately represent the precise problem in a (relatively) concise fashion).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50415
