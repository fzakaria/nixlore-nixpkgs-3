From: "mtn" <mtn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytorch: Move cudatoolkit to nativeBuildInputs
Date: Thu, 30 May 2019 06:04:09 +0000
Message-ID: <60002.c497214891@nixpkgs.nixlore.dev>
In-Reply-To: <60002@nixpkgs.nixlore.dev>
References: <60002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60002#issuecomment-497214891
X-GitHub-Login: mtn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm here after reading this and a few related issues (eg. #51671). Here is my `shell.nix` -- on first dropping into the this shell, PyTorch was built form source:
```
with import <nixpkgs> {};

let
  py = pkgs.python37;
in
stdenv.mkDerivation rec {
  name = "python-environment";

  buildInputs = [
    py
    py.pkgs.matplotlib
    py.pkgs.tkinter
    py.pkgs.numpy
    py.pkgs.pytorchWithCuda
  ];
}
```
However, during the build, there were several messages like "CUDA not available, skipping tests". Maybe relatedly, there were errors like "Error in cpuinfo: failed to parse the list of present procesors in /sys/devices/system/cpu/present". I can provide a full log if need be.

Additional outputs:
```
$LD_LIBRARY_PATH=/run/opengl-driver/lib
```
```
+-----------------------------------------------------------------------------+
| NVIDIA-SMI 415.27       Driver Version: 415.27       CUDA Version: 10.0     |
|-------------------------------+----------------------+----------------------+
```
In a python session:
```
>>> import torch
>>> torch.cuda.is_available()
False
>>>
```
I'm still pretty new to nix, so I might be doing something wrong. Should this have worked/what can I do to fix it?
