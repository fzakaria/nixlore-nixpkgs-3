From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia 1.0.1 PyPlot module compile fails: UndefVarError: v not defined
Date: Sat, 17 Nov 2018 01:25:12 +0000
Message-ID: <50415.c439575358@nixpkgs.nixlore.dev>
In-Reply-To: <50415@nixpkgs.nixlore.dev>
References: <50415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50415#issuecomment-439575358
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It works for me on master:

```bash
$ rm -rf ~/.julia
$ nix-shell -p julia_10 python curl --pure --run julia -I nixpkgs=https://github.com/NixOS/nixpkgs/archive/b8bb8638f3230097c03c88c06d05f3767f4c3d88.tar.gz
               _
   _       _ _(_)_     |  Documentation: https://docs.julialang.org
  (_)     | (_) (_)    |
   _ _   _| |_  __ _   |  Type "?" for help, "]?" for Pkg help.
  | | | | | | |/ _` |  |
  | | |_| | | | (_| |  |  Version 1.0.1 (2018-09-29)
 _/ |\__'_|_|_|\__'_|  |
|__/                   |
julia> using Pkg
julia> Pkg.add("PyPlot")
   Cloning default registries into /home/infinisil/.julia/registries
   Cloning registry General from "https://github.com/JuliaRegistries/General.git"
  Updating registry at `~/.julia/registries/General`
  Updating git-repo `https://github.com/JuliaRegistries/General.git`
 Resolving package versions...
 Installed VersionParsing ──── v1.1.3
 Installed LaTeXStrings ────── v1.0.3
 Installed Conda ───────────── v1.1.1
 Installed PyPlot ──────────── v2.6.3
 Installed FixedPointNumbers ─ v0.5.3
 Installed ColorTypes ──────── v0.7.5
 Installed PyCall ──────────── v1.18.5
 Installed Reexport ────────── v0.2.0
 Installed Colors ──────────── v0.9.5
 Installed MacroTools ──────── v0.4.4
 Installed Compat ──────────── v1.4.0
 Installed JSON ────────────── v0.19.0
  Updating `~/.julia/environments/v1.0/Project.toml`
  [d330b81b] + PyPlot v2.6.3
  Updating `~/.julia/environments/v1.0/Manifest.toml`
  [3da002f7] + ColorTypes v0.7.5
  [5ae59095] + Colors v0.9.5
  [34da2185] + Compat v1.4.0
  [8f4d0f93] + Conda v1.1.1
  [53c48c17] + FixedPointNumbers v0.5.3
  [682c06a0] + JSON v0.19.0
  [b964fa9f] + LaTeXStrings v1.0.3
  [1914dd2f] + MacroTools v0.4.4
  [438e738f] + PyCall v1.18.5
  [d330b81b] + PyPlot v2.6.3
  [189a3867] + Reexport v0.2.0
  [81def892] + VersionParsing v1.1.3
  [2a0f44e3] + Base64
  [ade2ca70] + Dates
  [8bb1440f] + DelimitedFiles
  [8ba89e20] + Distributed
  [b77e0a4c] + InteractiveUtils
  [76f85450] + LibGit2
  [8f399da3] + Libdl
  [37e2e46d] + LinearAlgebra
  [56ddb016] + Logging
  [d6f4376e] + Markdown
  [a63ad114] + Mmap
  [44cfe95a] + Pkg
  [de0858da] + Printf
  [3fa0cd96] + REPL
  [9a3f8284] + Random
  [ea8e919c] + SHA
  [9e88b42a] + Serialization
  [1a1011a3] + SharedArrays
  [6462fe0b] + Sockets
  [2f01184e] + SparseArrays
  [10745b16] + Statistics
  [8dfed614] + Test
  [cf7118a7] + UUIDs
  [4ec0a83e] + Unicode
  Building Conda ─→ `~/.julia/packages/Conda/uQitS/deps/build.log`
  Building PyCall → `~/.julia/packages/PyCall/0jMpb/deps/build.log`
julia> Pkg.build("PyCall")
  Building Conda ─→ `~/.julia/packages/Conda/uQitS/deps/build.log`
  Building PyCall → `~/.julia/packages/PyCall/0jMpb/deps/build.log`
julia>
```

Something that's a bit odd is that `julia` is defined as `julia_06`:
https://github.com/NixOS/nixpkgs/blob/d10c66c8cad36356f00e91fa2d4ff4f99525acb0/pkgs/top-level/all-packages.nix#L7134

when there's version `julia_10` available. Maybe you installed an older version? You can install `julia_10` with `nix-env -iA nixpkgs.julia_10`
