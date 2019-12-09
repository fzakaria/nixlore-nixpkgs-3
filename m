From: "nuance" <nuance@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Pytorch doesn't detect cuda 10-supported card
Date: Mon, 09 Dec 2019 00:16:46 +0000
Message-ID: <75079.c563015134@nixpkgs.nixlore.dev>
In-Reply-To: <75079@nixpkgs.nixlore.dev>
References: <75079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75079#issuecomment-563015134
X-GitHub-Login: nuance
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not quite sure what exactly I was doing wrong, but I figured this out:
```
{ pkgs ? import <nixpkgs> {
  config.allowUnfree = true;
} }:

let
  unstable = import <unstable> { config.allowUnfree = true; };
  nvidia_x11 = unstable.linuxPackages_5_3.nvidia_x11;
  cudatoolkit = unstable.cudatoolkit_10_0;
  cudnn = unstable.cudnn_cudatoolkit_10_0;
  python =  unstable.python3.withPackages(ps: [
    ps.pytorchWithCuda
  ]);
in pkgs.stdenv.mkDerivation {
  name = "cuda-env-shell";
  buildInputs = with pkgs; [ python ];
  shellHook = ''
      export LD_LIBRARY_PATH="${nvidia_x11}/lib"
   '';
}
```
(at which point the `test_cuda.py` example prints `True`)

I'm not sure if this is expected behavior or a bug, or maybe missing documentation - should the LD_LIBRARY_PATH be set by default somewhere?
