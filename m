From: "mjlbach" <mjlbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Pycuda: bump cudatoolkit dependency, fix boost, fix build
Date: Sun, 17 May 2020 19:55:01 +0000
Message-ID: <88031.rc426298306@nixpkgs.nixlore.dev>
In-Reply-To: <88031.rc426297980@nixpkgs.nixlore.dev>
References: <88031@nixpkgs.nixlore.dev> <88031.rc426297980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88031#discussion_r426298306
X-GitHub-Login: mjlbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pycuda/default.nix b/pkgs/development/python-modules/pycuda/default.nix
> @@ -2,7 +2,6 @@
>  , fetchPypi
>  , fetchFromGitHub
>  , Mako
> -, boost

When I try to compile with boost, I get the following error:

```
g++ -pthread -shared -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.2.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.18.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.31.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1g/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-zlib-1.2.11/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-bzip2-1.0.6.0.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-expat-2.2.8/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-xz-5.2.5/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-libffi-3.3/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-gdbm-1.18.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-sqlite-3.31.1/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-readline-6.3p08/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-ncurses-6.2/lib -L/nix/store/eeeeeeeeeeeeeeeeeeeeeeeeeeeeeeee-openssl-1.1.1g/lib build/temp.linux-x86_64-3.7/src/cpp/cuda.o build/temp.linux-x86_64-3.7/src/cpp/bitlog.o build/temp.linux-x86_64-3.7/src/wrapper/wrap_cudadrv.o build/temp.linux-x86_64-3.7/src/wrapper/mempool.o build/temp.linux-x86_64-3.7/src/wrapper/wrap_curand.o -L/nix/store/693d3mxvg13xswg132mrjs6cg448mh7b-boost-1.69.0/lib -L/nix/store/187m9ag5m39f0hnhh0la6dbqjmygdp0p-cudatoolkit-10.2.89/lib -L/nix/store/187m9ag5m39f0hnhh0la6dbqjmygdp0p-cudatoolkit-10.2.89/lib64 -L/nix/store/187m9ag5m39f0hnhh0la6dbqjmygdp0p-cudatoolkit-10.2.89/lib/stubs -L/nix/store/187m9ag5m39f0hnhh0la6dbqjmygdp0p-cudatoolkit-10.2.89/lib64/stubs -L/nix/store/187m9ag5m39f0hnhh0la6dbqjmygdp0p-cudatoolkit-10.2.89/lib -L/nix/store/187m9ag5m39f0hnhh0la6dbqjmygdp0p-cudatoolkit-10.2.89/lib64 -L/nix/store/187m9ag5m39f0hnhh0la6dbqjmygdp0p-cudatoolkit-10.2.89/lib/stubs -L/nix/store/187m9ag5m39f0hnhh0la6dbqjmygdp0p-cudatoolkit-10.2.89/lib64/stubs -L/nix/store/2dcsn57cgaxs92ha5swihrab0g3l2h6g-python3-3.7.7/lib -lboost_python3 -lboost_thread -lcuda -lcurand -lpython3.7m -o build/lib.linux-x86_64-3.7/pycuda/_driver.cpython-37m-x86_64-linux-gnu.so
/nix/store/a57856fs4m8ir6vlv14h3gq3sv9aq2lb-binutils-2.31.1/bin/ld: cannot find -lboost_python3
collect2: error: ld returned 1 exit status
error: command 'g++' failed with exit status 1
builder for '/nix/store/m91kqwgwpdajb4mj0gpk2phhkp25s2l5-python3.7-pycuda-2019.1.2.drv' failed with exit code 1
error: build of '/nix/store/m91kqwgwpdajb4mj0gpk2phhkp25s2l5-python3.7-pycuda-2019.1.2.drv' failed
```
