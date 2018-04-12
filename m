From: "smatting" <smatting@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Theano with CUDA support broken
Date: Thu, 12 Apr 2018 14:34:56 +0000
Message-ID: <38850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38850
X-GitHub-Login: smatting
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Theano with CUDA support is broken:

- the dependency `pkgs.linuxPackages.nvidia_x11` is missing from `Theano` and `libgpuarray` which results in Missing `libcuda.so` error when importing Theano in Python (see below)
- The wrapped `g++` which is used by Theano at runtime is not including/linking the necessary libraries which results in errors when you try to run a Theano model

### Steps to reproduce

NOTE: To be able to reproduce you need a machine with a NVIDIA GPU. To install the necessary kernel driver on Nixos make sure you have
```
services.xserver.videoDrivers = [ "nvidia" ];
nixpkgs.config.allowUnfree = true;
```
in your `configuration.nix`.

Create a `shell.nix`
```
with import <nixpkgs> {}; (python36.withPackages (ps: [(ps.Theano.override { cudaSupport=true; cudnnSupport = true;})])).env
```
Start a nix-shell from it: `$ nix-shell`
```sh
[nix-shell] $
[nix-shell] $ THEANO_FLAGS='device=cuda,floatX=float32,device=cuda,force_device=True' python3 -c 'import theano'

ERROR (theano.gpuarray): Could not initialize pygpu, support disabled
Traceback (most recent call last):
  File "/nix/store/vlxn4qd6s99i30p1l4phnvc1kcj7clyc-python3-3.6.4-env/lib/python3.6/site-packages/theano/gpuarray/__init__.py", line 227, in <module>
    use(config.device)
  File "/nix/store/vlxn4qd6s99i30p1l4phnvc1kcj7clyc-python3-3.6.4-env/lib/python3.6/site-packages/theano/gpuarray/__init__.py", line 214, in use
    init_dev(device, preallocate=preallocate)
  File "/nix/store/vlxn4qd6s99i30p1l4phnvc1kcj7clyc-python3-3.6.4-env/lib/python3.6/site-packages/theano/gpuarray/__init__.py", line 99, in init_dev
    **args)
  File "pygpu/gpuarray.pyx", line 651, in pygpu.gpuarray.init
  File "pygpu/gpuarray.pyx", line 587, in pygpu.gpuarray.pygpu_init
pygpu.gpuarray.GpuArrayException: b'Could not load "libcuda.so": libcuda.so: cannot open shared object file: No such file or directory'
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.32, NixOS, 18.03pre131740.09bca91e3b5 (Impala)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.03.131953.cc95cbed4a2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38850
