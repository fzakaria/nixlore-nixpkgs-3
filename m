From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Julia 1.0.1 PyPlot module compile fails: UndefVarError: v not defined
Date: Sat, 17 Nov 2018 13:32:27 +0000
Message-ID: <50415.c439617237@nixpkgs.nixlore.dev>
In-Reply-To: <50415@nixpkgs.nixlore.dev>
References: <50415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50415#issuecomment-439617237
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, it is not problem-free, however. I tried importing PyPlot, and now I'm getting the error:
```bash
ERROR: LoadError: InitError: PyError (PyImport_ImportModule

The Python package matplotlib could not be found by pyimport. Usually this means
that you did not install matplotlib in the Python version being used by PyCall.

PyCall is currently configured to use the Python version at:

python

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
```
When I import PyPlot. This is even though python3.6-matplotlib **is** installed (which I know because I keep running `nix-env -i python3.6-matplotlib`, here's a screenshot if you want proof:
![screenshot_20181117_233326](https://user-images.githubusercontent.com/4717341/48661652-35fa8b80-eac1-11e8-964e-d5aa978a2279.png)). Sometimes if I keep running `using PyPlot` this error goes away. In those cases, plot(x,y) returns this error (when `n=0:1:10; x=cos.(pi*n/10); y=acos.(x*1/10)`, `size(x)` and `size(y)` return the same result: `(11,)`):
```bash
ERROR: ArgumentError: haskey of NULL PyObject
Stacktrace:
 [1] haskey(::PyCall.PyObject, ::String) at /home/fusion809/.julia/packages/PyCall/0jMpb/src/PyCall.jl:310
 [2] #plot#85(::Base.Iterators.Pairs{Union{},Union{},Tuple{},NamedTuple{(),Tuple{}}}, ::Function, ::Array{Float64,1}, ::Vararg{Array{Float64,1},N} where N) at /home/fusion809/.julia/packages/PyPlot/fZuOQ/src/PyPlot.jl:176
 [3] plot(::Array{Float64,1}, ::Vararg{Array{Float64,1},N} where N) at /home/fusion809/.julia/packages/PyPlot/fZuOQ/src/PyPlot.jl:176
 [4] top-level scope at none:0
```
Running this exact series of commands gives the expected plot when Julia is re-installed with Arch's pacman, Nix's Julia installed is removed and so is the old ~/.julia directory and the required PyPlot module is recompiled for Arch's Julia install:

![figure_1](https://user-images.githubusercontent.com/4717341/48661717-24fe4a00-eac2-11e8-830e-8460ddd7ce1e.png)
