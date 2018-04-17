From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix clblas and libgpuarray on darwin
Date: Tue, 17 Apr 2018 02:29:44 +0000
Message-ID: <38971.c381811318@nixpkgs.nixlore.dev>
In-Reply-To: <38971@nixpkgs.nixlore.dev>
References: <38971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38971#issuecomment-381811318
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.38971&attempt_id=d37bd118-9e32-4f97-9726-bd5b9b3aae7f)

Attempted: python3Packages.Theano, python2Packages.Theano, python27Packages.libgpuarray, python3Packages.libgpuarray, clblas

Partial log (click to expand)
```
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/9af4c4hfrphrqdsl1gad9gss6d8vabfg-python3.6-Theano-1.0.1
strip is /nix/store/j75dgadrff2d1fyc4fczmcgqkid2imdx-binutils-2.30/bin/strip
stripping (with command strip and flags -S) in /nix/store/9af4c4hfrphrqdsl1gad9gss6d8vabfg-python3.6-Theano-1.0.1/lib  /nix/store/9af4c4hfrphrqdsl1gad9gss6d8vabfg-python3.6-Theano-1.0.1/bin
patching script interpreter paths in /nix/store/9af4c4hfrphrqdsl1gad9gss6d8vabfg-python3.6-Theano-1.0.1
/nix/store/9af4c4hfrphrqdsl1gad9gss6d8vabfg-python3.6-Theano-1.0.1/lib/python3.6/site-packages/theano/misc/check_blas_many.sh: interpreter directive changed from "/bin/bash" to "/nix/store/xn5gv3lpfy91yvfy9b0i7klfcxh9xskz-bash-4.4-p19/bin/bash"
head: error writing 'standard output': Broken pipe
checking for references to /build in /nix/store/9af4c4hfrphrqdsl1gad9gss6d8vabfg-python3.6-Theano-1.0.1...
wrapping `/nix/store/9af4c4hfrphrqdsl1gad9gss6d8vabfg-python3.6-Theano-1.0.1/bin/theano-nose'...
wrapping `/nix/store/9af4c4hfrphrqdsl1gad9gss6d8vabfg-python3.6-Theano-1.0.1/bin/theano-cache'...
```
