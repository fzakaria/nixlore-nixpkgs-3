From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python ctypes extension fails to build due to purity issues
Date: Sun, 24 Feb 2019 09:47:28 +0000
Message-ID: <56285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56285
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

when building python for one arch, on a host that supports a more powerful arch, python can pick the wrong assembly when internally building libffi
```
building '_ctypes' extension
/build/Python-2.7.15/Modules/_ctypes/libffi/src/aarch64/sysv.S:105: Error: bad instruction `stp x29,x30,[sp,#-16]!'
```
that is the build-log from building an `armv7l-linux` python on an `aarch64-linux` kernel
the python is otherwise usable, and the build passes, but ctypes will fail to import later on, in other derivations (such as `setuptools`)

the existance of `$out/lib/python2.7/lib-dynload/_ctypes.so` is also a sign of if it worked or not, and a really cheap way to stop "bad" python builds from poisoning the cache is to just `ls -l` that path in a phase, so the build fails without it
### Steps to reproduce

`ssh aarch64.nixos.community "nix-build '<nixpkgs>' -A python --argstr system armv7l-linux -Q"`

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56285
