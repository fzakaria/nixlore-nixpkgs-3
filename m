From: "Hodapp87" <Hodapp87@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mxnet lies about its version
Date: Mon, 14 May 2018 15:40:20 +0000
Message-ID: <39235.c388863029@nixpkgs.nixlore.dev>
In-Reply-To: <39235@nixpkgs.nixlore.dev>
References: <39235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39235#issuecomment-388863029
X-GitHub-Login: Hodapp87
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was any work done on this? I wrote my own derivation to work around this and had completely forgotten about this bug, but I've attached the shell.nix I am using for 18.03 if it's any help. I may make a PR on this for Nixpkgs master if it's still mostly unsolved.
```nix
{ pkgsPath ? <nixpkgs> }:

let pkgs = import pkgsPath {
       overlays = [ (self: super: {
           customPython = super.python36.override {
               packageOverrides = python-self: python-super: {
                  numpy = python-super.numpy.overrideAttrs ( oldAttrs: rec {
                     pname = "numpy";
                     version = "1.13.3";
                     name = "${pname}-${version}";
                     src = python-self.fetchPypi {
                         inherit pname version;
                         extension = "zip";
                         sha256 = "0l576ngjbpjdkyja6jd16znxyjshsn9ky1rscji4zg5smpaqdvin";
                     };
                  });
                  graphviz = python-super.graphviz.overrideAttrs ( oldAttrs: rec {
                     version = "0.8.1";
                     name = "graphviz-${version}";
                     src = pkgs.fetchurl {
                         url = "mirror://pypi/g/graphviz/${name}.zip";
                         sha256 = "00rzqsmq25b0say05vix5xivchdvsv83jl2i8pkryqd0nz4bxzvb";
                     };
                  });
               };
           };
       } ) ]; };
    stdenv = pkgs.stdenv;

    # The below should be near identical to 18.03's mxnet derivation,
    # except for USE_OLDCMAKECUDA (search it), adding perl to
    # buildInputs, changing the hash to 
    # 138di308s6bwlh7na40mgq2kjrk5x1pf03jcw4yvazpbwb4lpbmm
    # (see https://github.com/NixOS/nixpkgs/issues/39235),
    # and adding llvmPackages.openmp because otherwise the resultant
    # libmxnet.so can't find libomp.so.
    # 
    # The Python module requires different versions of graphviz and numpy.
    mxnet_110 = stdenv.mkDerivation rec {

      cudaSupport = true;
      cudnnSupport = true;
      cudatoolkit = pkgs.cudatoolkit9;
      cudnn = pkgs.cudnn_cudatoolkit9;
  
      name = "mxnet-${version}";
      version = "1.1.0";

      # Submodules needed
      src = pkgs.fetchgit {
        url = "https://github.com/apache/incubator-mxnet";
        rev = "refs/tags/${version}";
        sha256 = "138di308s6bwlh7na40mgq2kjrk5x1pf03jcw4yvazpbwb4lpbmm";
      };
    
      nativeBuildInputs = [ pkgs.cmake ];
    
      buildInputs = with pkgs; [ opencv gtest openblas liblapack perl llvmPackages.openmp ]
                  ++ lib.optionals cudaSupport [ cudatoolkit pkgs.linuxPackages.nvidia_x11 ]
                  ++ lib.optional cudnnSupport cudnn;
    
      cmakeFlags =
        (if cudaSupport then [
          # https://github.com/apache/incubator-mxnet/pull/9940
          "-DUSE_OLDCMAKECUDA=ON"
          "-DCUDA_ARCH_NAME=All"
          "-DCUDA_HOST_COMPILER=${cudatoolkit.cc}/bin/cc"
        ] else [ "-DUSE_CUDA=OFF" ])
        ++ pkgs.lib.optional (!cudnnSupport) "-DUSE_CUDNN=OFF";
    
      installPhase = ''
        install -Dm755 libmxnet.so $out/lib/libmxnet.so
        cp -r ../include $out
      '';
    
      enableParallelBuilding = true;
    
      meta = with stdenv.lib; {
        description = "Lightweight, Portable, Flexible Distributed/Mobile Deep Learning with Dynamic, Mutation-aware Dataflow Dep Scheduler";
        homepage = https://mxnet.incubator.apache.org/;
        maintainers = with maintainers; [ abbradar ];
        license = licenses.asl20;
        platforms = platforms.linux;
      };
    };
    mxnet_cuda = mxnet_110;
    mxnet = with pkgs.customPython.pkgs; buildPythonPackage rec {
      inherit (mxnet_cuda) name version src meta;

      buildInputs = [ ];
      propagatedBuildInputs = [ requests numpy graphviz mxnet_cuda ];

      LD_LIBRARY_PATH = stdenv.lib.makeLibraryPath [ mxnet_cuda ];

      doCheck = !isPy3k;

      preConfigure = ''
        cd python
      '';

      postInstall = ''
        rm -rf $out/mxnet
        ln -s ${mxnet_cuda}/lib/libmxnet.so $out/${python.sitePackages}/mxnet
      '';
    };
    python_with_deps = pkgs.customPython.withPackages (
        ps: [mxnet ps.jupyter ps.easydict ps.scikitimage ps.matplotlib]);
in stdenv.mkDerivation rec {
  name = "mxnet_test";

  buildInputs = with pkgs; [ python_with_deps ];
}
```
