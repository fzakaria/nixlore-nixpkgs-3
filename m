From: "raisedbyfinches" <raisedbyfinches@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't build Arpack in Julia
Date: Sun, 05 Jan 2020 19:09:20 +0000
Message-ID: <70536.c570938493@nixpkgs.nixlore.dev>
In-Reply-To: <70536@nixpkgs.nixlore.dev>
References: <70536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70536#issuecomment-570938493
X-GitHub-Login: raisedbyfinches
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't need all of the other stuff, I just want to get Arpack installed so I can use Gadfly, so I wrote the following default.nix:
```nix
with import <nixpkgs> {};

stdenv.mkDerivation rec {
  name = "julia-env";
  version = julia_11.version;
  buildInputs = [
    julia_11
    arpack
    gfortran.cc
    (pkgs.runCommand "openblas64_" {} ''
      mkdir -p "$out"/lib/
      ln -s ${openblasCompat}/lib/libopenblas.so "$out"/lib/libopenblas64_.so.0
    '')
  ];
}
```
and using `]add Arpack` in the julia within my nix-shell:
```sh
[nix-shell:~/Projects/documentation/synthetic]$ type julia
julia is /nix/store/rf86v5scp515l92gb5fff6rsjy25r2i1-julia-1.1.1/bin/julia
```
still yields me:
```
  Building Arpack → `~/.julia/packages/Arpack/zCmTA/deps/build.log`
┌ Error: Error building `Arpack`: 
│ [ Info: Downloading https://github.com/JuliaBinaryWrappers/Arpack_jll.jl/releases/download/Arpack-v3.5.0+2/Arpack.v3.5.0.x86_64-linux-gnu-libgfortran4.tar.gz to /home/aloysius/.julia/packages/Arpack/zCmTA/deps/usr/downloads/Arpack.v3.5.0.x86_64-linux-gnu-libgfortran4.tar.gz...
│ ERROR: LoadError: LibraryProduct(nothing, ["libarpack"], :libarpack, "Prefix(/home/aloysius/.julia/packages/Arpack/zCmTA/deps/usr)") is not satisfied, cannot generate deps.jl!
│ Stacktrace:
│  [1] error(::String) at /nix/store/rf86v5scp515l92gb5fff6rsjy25r2i1-julia-1.1.1/lib/julia/sys.so:?
│  [2] #write_deps_file#152(::Bool, ::Function, ::String, ::Array{LibraryProduct,1}) at /home/aloysius/.julia/packages/BinaryProvider/kcGxO/src/Products.jl:414
│  [3] (::getfield(BinaryProvider, Symbol("#kw##write_deps_file")))(::NamedTuple{(:verbose,),Tuple{Bool}}, ::typeof(write_deps_file), ::String, ::Array{LibraryProduct,1}) at ./none:0
│  [4] top-level scope at none:0
│  [5] include_relative(::Module, ::String) at /nix/store/rf86v5scp515l92gb5fff6rsjy25r2i1-julia-1.1.1/lib/julia/sys.so:?
│  [6] include(::Module, ::String) at /nix/store/rf86v5scp515l92gb5fff6rsjy25r2i1-julia-1.1.1/lib/julia/sys.so:?
│  [7] include(::String) at ./client.jl:403
│  [8] top-level scope at none:0
│ in expression starting at /home/aloysius/.julia/packages/Arpack/zCmTA/deps/build.jl:74
[19:03:41] ######################################################################## 100.0% 
└ @ Pkg.Operations /build/source/usr/share/julia/stdlib/v1.1/Pkg/src/Operations.jl:1075
```
On inspection it has downloaded Arpack in `deps/usr/download` and the sha256 sums match so is this more broken than before?
nix run nixpkgs.nix-info -c nix-info -m output:
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.92, NixOS, 19.09.1748.ad1e1af5ad3 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(aloysius): `"home-manager-19.09"`
 - channels(root): `"nixos-19.09.1748.ad1e1af5ad3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
