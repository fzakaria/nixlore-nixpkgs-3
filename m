From: "kendricktan" <kendricktan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to Install PyTorch CUDA on non NixOS Machines
Date: Tue, 28 Aug 2018 05:44:16 +0000
Message-ID: <45692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45692
X-GitHub-Login: kendricktan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm currently trying to install PyTorch CUDA (v0.3.1) with cuda enabled through Nix on Ubuntu 16.04,  however it keeps throwing an impure error
```
impure path /usr/local/cuda/lib64/libcudart.so' used in link
```
### Steps to reproduce

1. Download contents of the two files below. (pytorch.nix is in ./env/ folder).
2. Run `nix-shell`

__./nix/pytorch.nix__
```nix
{ buildPythonPackage,
  cudaSupport ? false, cudatoolkit ? null, cudnn ? null,
  fetchFromGitHub, fetchpatch, lib, numpy, pyyaml, cffi, typing, cmake,
  stdenv, linkFarm, symlinkJoin,
  utillinux, which }:

assert cudnn == null || cudatoolkit != null;
assert !cudaSupport || cudatoolkit != null;

let
  cudatoolkit_joined = symlinkJoin {
    name = "${cudatoolkit.name}-unsplit";
    paths = [ cudatoolkit.out cudatoolkit.lib ];
  };

  # Normally libcuda.so.1 is provided at runtime by nvidia-x11 via
  # LD_LIBRARY_PATH=/run/opengl-driver/lib.  We only use the stub
  # libcuda.so from cudatoolkit for running tests, so that we don’t have
  # to recompile pytorch on every update to nvidia-x11 or the kernel.
  cudaStub = linkFarm "cuda-stub" [{
    name = "libcuda.so.1";
    path = "${cudatoolkit}/lib/stubs/libcuda.so";
  }];
  cudaStubEnv = lib.optionalString cudaSupport
    "LD_LIBRARY_PATH=${cudaStub}\${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH} ";

in buildPythonPackage rec {
  version = "0.3.1";
  pname = "torch";
  name = "${pname}-${version}";

  doCheck = false;

  src = fetchFromGitHub {
    owner  = "pytorch";
    repo   = "pytorch";
    rev    = "v${version}";
    fetchSubmodules = true;
    sha256 = "1k8fr97v5pf7rni5cr2pi21ixc3pdj3h3lkz28njbjbgkndh7mr3";
  };

  patches = [
    (fetchpatch {
      # make sure stdatomic.h is included when checking for ATOMIC_INT_LOCK_FREE
      # Fixes this test failure:
      # RuntimeError: refcounted file mapping not supported on your system at /tmp/nix-build-python3.6-pytorch-0.3.0.drv-0/source/torch/lib/TH/THAllocator.c:525
      url = "https://github.com/pytorch/pytorch/commit/502aaf39cf4a878f9e4f849e5f409573aa598aa9.patch";
      stripLen = 3;
      extraPrefix = "torch/lib/";
      sha256 = "1miz4lhy3razjwcmhxqa4xmlcmhm65lqyin1czqczj8g16d3f62f";
    })
  ];

  postPatch = ''
    substituteInPlace test/run_test.sh --replace \
      "INIT_METHOD='file://'\$TEMP_DIR'/shared_init_file' \$PYCMD ./test_distributed.py" \
      "echo Skipped for Nix package"
  '';

  preConfigure = lib.optionalString cudaSupport ''
    export CC=${cudatoolkit.cc}/bin/gcc CXX=${cudatoolkit.cc}/bin/g++
  '' + lib.optionalString (cudaSupport && cudnn != null) ''
    export CUDNN_INCLUDE_DIR=${cudnn}/include
  '';

  buildInputs = [
     cmake
     numpy.blas
     utillinux
     which
  ] ++ lib.optionals cudaSupport [cudatoolkit_joined cudnn];

  propagatedBuildInputs = [
    cffi
    numpy
    pyyaml
  ];

  checkPhase = ''
    ${cudaStubEnv}${stdenv.shell} test/run_test.sh
  '';

  meta = {
    description = "Tensors and Dynamic neural networks in Python with strong GPU acceleration.";
    homepage = http://pytorch.org/;
    license = lib.licenses.bsd3;
    platforms = lib.platforms.linux;
    maintainers = with lib.maintainers; [ teh ];
  };
}
```
__default.nix__
```nix
{ pkgs ? import <nixpkgs> {}}:

with pkgs;let
  pytorch_0_3_10 = pkgs.callPackage ./nix/pytorch.nix {   
    buildPythonPackage = python36Packages.buildPythonPackage;
    numpy = python36Packages.numpy;
    pyyaml = python36Packages.pyyaml;
    cffi = lispPackages.cffi;
    typing = pkgs.typing;
    cudaSupport = false;
    cudatoolkit = pkgs.cudatoolkit8;
    cudnn = pkgs.cudnn_cudatoolkit8;
  };
in
  stdenv.mkDerivation rec {
  name = "pytorchenv";

  # Boilderplate for builable env
  env = buildEnv { name = name; paths = buildInputs; };
  builder = builtins.toFile "builder.sh" ''
    source $stdenv/setup; ln -s $env $out
  '';

  buildInputs = [
    (python36.buildEnv.override {
      extraLibs = with python36Packages; [
        pytorch_0_3_10
      ];
    })
  ];
}
```
## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.4.0-1066-aws, Ubuntu, 16.04.3 LTS (Xenial Xerus)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(ubuntu): `"nixpkgs-18.09pre150352.7c826371c49"`
 - nixpkgs: `/home/ubuntu/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45692
