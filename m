From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia 1.0.1 PyPlot module compile fails: UndefVarError: v not defined
Date: Sat, 01 Dec 2018 20:30:39 +0000
Message-ID: <50415.c443456207@nixpkgs.nixlore.dev>
In-Reply-To: <50415@nixpkgs.nixlore.dev>
References: <50415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50415#issuecomment-443456207
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On NixOS I'm getting this error when calling a program that use PyPlot:
```
julia> include("Double-pendulum.jl")
  Updating registry at `~/.julia/registries/General`
  Updating git-repo `https://github.com/JuliaRegistries/General.git`
 Resolving package versions...
  Updating `~/.julia/environments/v1.0/Project.toml`
 [no changes]
  Updating `~/.julia/environments/v1.0/Manifest.toml`
 [no changes]
 Resolving package versions...
  Updating `~/.julia/environments/v1.0/Project.toml`
 [no changes]
  Updating `~/.julia/environments/v1.0/Manifest.toml`
 [no changes]
[ Info: Recompiling stale cache file /home/fusion809/.julia/compiled/v1.0/PyPlot/oatAj.ji for PyPlot [d330b81b-6aea-500a-939a-2ce795aea3ee]
ERROR: LoadError: InitError: PyError (PyImport_ImportModule

The Python package matplotlib could not be found by pyimport. Usually this means
that you did not install matplotlib in the Python version being used by PyCall.

PyCall is currently configured to use the Python version at:

/home/fusion809/.nix-profile/bin/python

and you should use whatever mechanism you usually use (apt-get, pip, conda,
etcetera) to install the Python package containing the matplotlib module.

One alternative is to re-configure PyCall to use a different Python
version on your system: set ENV["PYTHON"] to the path/name of the python
executable you want to use, run Pkg.build("PyCall"), and re-launch Julia.

Another alternative is to configure PyCall to use a Julia-specific Python
distribution via the Conda.jl package (which installs a private Anaconda
Python distribution), which has the advantage that packages can be installed
and kept up-to-date via Julia.  As explained in the PyCall documentation,
set ENV["PYTHON"]="", run Pkg.build("PyCall"), and re-launch Julia. Then,
To install the matplotlib module, you can use `pyimport_conda("matplotlib", PKG)`,
where PKG is the Anaconda package the contains the module matplotlib,
or alternatively you can use the Conda package directly (via
`using Conda` followed by `Conda.add` etcetera).

) <type 'exceptions.ImportError'>
ImportError('No module named matplotlib',)

Stacktrace:
 [1] pyimport(::String) at /home/fusion809/.julia/packages/PyCall/0jMpb/src/PyCall.jl:486
 [2] pyimport_conda(::String, ::String, ::String) at /home/fusion809/.julia/packages/PyCall/0jMpb/src/PyCall.jl:650
 [3] pyimport_conda at /home/fusion809/.julia/packages/PyCall/0jMpb/src/PyCall.jl:649 [inlined]
 [4] __init__() at /home/fusion809/.julia/packages/PyPlot/fZuOQ/src/init.jl:174
 [5] _include_from_serialized(::String, ::Array{Any,1}) at ./loading.jl:630
 [6] _require_from_serialized(::String) at ./loading.jl:681
 [7] macro expansion at ./logging.jl:317 [inlined]
 [8] _require(::Base.PkgId) at ./loading.jl:944
 [9] require(::Base.PkgId) at ./loading.jl:855
 [10] require(::Module, ::Symbol) at ./logging.jl:311
 [11] include at ./boot.jl:317 [inlined]
 [12] include_relative(::Module, ::String) at ./loading.jl:1041
 [13] include(::Module, ::String) at ./sysimg.jl:29
 [14] include(::String) at ./client.jl:388
 [15] top-level scope at none:0
during initialization of module PyPlot
in expression starting at /data/GitHub/mine/scripts/julia-scripts/Double-pendulum.jl:50
```
Here is the Double-pendulum.jl script: https://github.com/fusion809/julia-scripts/blob/733b14d4fad9c2aaf39b9048aab304520328fbdb/Double-pendulum.jl.
