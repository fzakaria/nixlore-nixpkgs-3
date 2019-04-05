From: "smatting" <smatting@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytorch: fix CUDA support
Date: Fri, 05 Apr 2019 10:15:20 +0000
Message-ID: <57438.c480223480@nixpkgs.nixlore.dev>
In-Reply-To: <57438@nixpkgs.nixlore.dev>
References: <57438@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57438#issuecomment-480223480
X-GitHub-Login: smatting
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @dnaq!
I can confirm that with @FRidh proposed changes also build and works.

Here is what I have tested:
```
  nativeBuildInputs = [
     cmake
     utillinux
     which
     numpy.blas
  ] ++ lib.optionals cudaSupport [ cudatoolkit_joined cudnn ]
    ++ lib.optionals stdenv.isLinux [ numactl ];

  buildInputs = [
     numpy.blas
  ] ++ lib.optionals cudaSupport [ cudatoolkit_joined cudnn ]
    ++ lib.optionals stdenv.isLinux [ numactl ];

  propagatedBuildInputs = [
    cffi
    numpy
    pyyaml
    numpy.blas
  ] ++ lib.optional (pythonOlder "3.5") typing
    ++ lib.optionals cudaSupport [ cudatoolkit_joined cudnn ];
```

Could you please add this as a comment on the top of the package?

```
# NOTE: To be able to use the CUDA version of this package,
# you need to manually load the CUDA library from your installed nvidia driver.
# On a NixOs machine this can be done by adding
#
# environment.variables = {
#     LD_PRELOAD = "${pkgs.linuxPackages.nvidia_x11}/lib/libcuda.so:${pkgs.linuxPackages.nvidia_x11}/lib/libnvidia-fatbinaryloader.so";
# };
#
# to your configuration.nix
```
