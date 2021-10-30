From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libGL not working on non-NixOS (without setting up)
Date: Sat, 30 Oct 2021 18:11:12 +0000
Message-ID: <9415.c955571798@nixpkgs.nixlore.dev>
In-Reply-To: <9415@nixpkgs.nixlore.dev>
References: <9415@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9415#issuecomment-955571798
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @arximboldi! Some thoughts:

- Is the `shim` directory correctly populated?
- Maybe the wrapped executable is ignoring `LD_LIBRARY_PATH` because the environment is cleared before the dynamic linker is invoked (eg. the executable is itself a bash script invoking a binary...)?
- Try to remove some shared libraries from `shim`, maybe you are trying to force the use of a host library that is overriding a critical/heavily patched library from nixpkgs. The most you can remove from `shim` the better. For instance, in my case `libGLX.so` and `libGLX_indirect.so` were not required.
- The patterns you use to find host libraries are matching multiple versions: `*.so.1`,  `*.so.2`, ... To minimize incompatibilities, maybe you could try to match only the versions that are also present in the closure of your Nix package.
- Did you try to run your wrapped executable outside of an AppImage? You can install Nix on Ubuntu, copy the closure of your Nix package, and run it directly. This will be easier to debug, as AppImage is introducing another layer of complexity.
- In my case, I had problems caused by missing dynamic libraries loaded through `dlopen()`. To debug this, I used `strace` and [this script](https://github.com/timjrd/OpenSpace.AppImage/blob/master/broken-dlopen.hs).
