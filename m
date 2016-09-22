From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mesa_noglu.drivers closure size increase
Date: Thu, 22 Sep 2016 12:27:52 +0000
Message-ID: <18840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18840
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The LLVM package in the closure of `mesa_noglu.drivers` has increased dramatically from 16.03 to 16.09, from 77 MiB to 194 MiB:

```
#16.03
$ nix path-info -rs $(nix-build -A mesa_noglu.drivers) | grep llvm
/nix/store/cyr7nnpp7wvz121ig7mpnvcn8qq3hl18-llvm-3.7.1                     80634520

#16.09
$ nix path-info -rs $(nix-build -A mesa_noglu.drivers) | grep llvm
/nix/store/xdjw917wvykbjp6ymxj3mn7fhj1fl3xr-llvm-3.9.0                    204421320
```

In fact `llvm` is the biggest package in my 16.09 system closure.

In 16.03, the `llvm` package only contained .so libraries, but now it also includes static libraries (109 MiB).  Maybe these should be moved to a `dev` output, or removed altogether (if we're not using the static libraries anywhere)?

Ping @vcunat. Do you know if there is any obstacle to splitting `llvm` into multiple outputs?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18840
