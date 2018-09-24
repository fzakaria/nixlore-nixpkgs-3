From: "akamaus" <akamaus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot build pytorch
Date: Mon, 24 Sep 2018 18:20:38 +0000
Message-ID: <46032.c424074639@nixpkgs.nixlore.dev>
In-Reply-To: <46032@nixpkgs.nixlore.dev>
References: <46032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46032#issuecomment-424074639
X-GitHub-Login: akamaus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jyp 
Looks like I more or less understood what's going on. Torch's C wrapper _C.cpython-36m-x86_64-linux-gnu.so contains some symbols which are not resolved by library's direct dependencies:
```
0000000000000000         *UND*  0000000000000000              nvrtcGetProgramLogSize
0000000000000000         *UND*  0000000000000000              nvrtcCompileProgram
0000000000000000         *UND*  0000000000000000              nvrtcCreateProgram
0000000000000000         *UND*  0000000000000000              nvrtcGetErrorString
0000000000000000         *UND*  0000000000000000              nvrtcDestroyProgram
0000000000000000         *UND*  0000000000000000              nvrtcGetProgramLog
0000000000000000         *UND*  0000000000000000              nvrtcGetPTXSize
0000000000000000         *UND*  0000000000000000              nvrtcGetPTX
```
They come from libnvrtc.so.9.1 which is a dependency of _nvrtc.cpython-36m-x86_64-linux-gnu.so. And the latter library is cowardly loaded in `torch.__init__`:
```
try:
    import torch._nvrtc
except ImportError:
    pass
```
And besides other things it's depends on cuda library coming from currently loaded driver:
```
ldd /nix/store/6grsp98w0xbzf9ajizv5n1s82z115n7f-python3.6-pytorch-0.4.1/lib/python3.6/site-packages/torch/_nvrtc.cpython-36m-x86_64-linux-gnu.so |grep cuda  
        libcuda.so.1 => /run/opengl-driver/lib/libcuda.so.1 (0x00007f2a03173000)
        libnvrtc.so.9.1 => /nix/store/1636k54rcgcqc77z0gww0d8xg0dlrr2h-cudatoolkit-9.1.85.1-unsplit/lib64/libnvrtc.so.9.1 (0x00007f2a01a45000)
```

In user's environment there is LD_LIBRARY_PATH pointing to driver's directory:
```
echo $LD_LIBRARY_PATH                                                                                                                                                                     
/run/opengl-driver/lib:/run/opengl-driver-32/lib
```
In pure shell LD_LIBRARY_PATH is empty.
So basically we need to setup a proper variable value.
