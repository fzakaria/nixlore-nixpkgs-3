From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [python] ctypes.util.find_library should return full path to the library
Date: Fri, 10 Apr 2015 15:32:07 +0000
Message-ID: <7307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7307
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m trying to run a Python project that uses `libnfc` in `nix-shell`. The code does

``` python
ctypes.util.find_library('nfc')
```

and for some strange reason this returns just `libnfc.so.5`. I’m not sure how `find_library` works, but the docs say:

> On Linux, `find_library()` tries to run external programs (`/sbin/ldconfig`, `gcc`, and `objdump`) to find the library file.

Unfortunately this doesn’t seem to work, even though `g++` successfully builds a C++ program that depends on `libnfc`. Any ideas why this is happening? Why isn’t it able to figure out the path to `libnfc`? Shouldn’t `ctypes.util.find_library` be patched in nixpkgs to avoid running weird programs and just check the environment variables?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7307
