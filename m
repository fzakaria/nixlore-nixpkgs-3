From: "currymj" <currymj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia: wrong compiler?
Date: Wed, 07 Feb 2018 23:50:03 +0000
Message-ID: <34135.c363952112@nixpkgs.nixlore.dev>
In-Reply-To: <34135@nixpkgs.nixlore.dev>
References: <34135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34135#issuecomment-363952112
X-GitHub-Login: currymj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have also noticed this problem. Additional info: it persists even in FHS-compatible environments, if that matters.

Also, this is interesting:

```
julia> error("test")
ERROR: test
Stacktrace:
 [1] error(::String) at ./error.jl:21
```

errors work fine if typed in at the REPL. If I then define a file named `test.jl` containing the single line `error("test")`, I get a segfault running `julia test.jl` (output at bottom, let me know if I should move it to a gist).

However, including the file from the REPL does not cause problems.

```
julia> include("test.jl")
ERROR: LoadError: test
Stacktrace:
 [1] error(::String) at ./error.jl:21
 [2] include_from_node1(::String) at ./loading.jl:576
 [3] include(::String) at ./sysimg.jl:14
while loading /home/curry/test.jl, in expression starting on line 1
```

Finally, I tried defining a function that just immediately calls `error`. If the function was called from the REPL, things were fine; if it was called in code invoked from the shell, it segfaulted.


Segfault output:
```
[nix-shell:~]$ julia test.jl

signal (11): Segmentation fault
while loading no file, in expression starting on line 0
get at /nix/store/8h8zfp48ha0yw7ala3pz29d7ml7bdwjc-gfortran-6.4.0/include/c++/6.4.0/bits/unique_ptr.h:308 [inlined]
getBinary at /nix/store/lkikwvfb5ikhg95bnmkqvflkw5ayzcwr-llvm-3.9.1/include/llvm/Object/Binary.h:181 [inlined]
jl_dylib_DI_for_fptr at /build/source/src/debuginfo.cpp:1242
jl_getDylibFunctionInfo at /build/source/src/debuginfo.cpp:1397 [inlined]
jl_getFunctionInfo at /build/source/src/debuginfo.cpp:1633
jl_lookup_code_address at /build/source/src/stackwalk.c:348
lookup at ./stacktraces.jl:125
collect_to! at ./array.jl:508
_collect at ./array.jl:489
stacktrace at ./stacktraces.jl:151
display_error at ./client.jl:126
unknown function (ip: 0x7f934b35a6dd)
jl_call_fptr_internal at /build/source/src/julia_internal.h:339 [inlined]
jl_call_method_internal at /build/source/src/julia_internal.h:358 [inlined]
jl_apply_generic at /build/source/src/gf.c:1926
display_error at ./client.jl:140
unknown function (ip: 0x7f934b35a146)
jl_call_fptr_internal at /build/source/src/julia_internal.h:339 [inlined]
jl_call_method_internal at /build/source/src/julia_internal.h:358 [inlined]
jl_apply_generic at /build/source/src/gf.c:1926
do_call at /build/source/src/interpreter.c:75
eval at /build/source/src/interpreter.c:242
eval_body at /build/source/src/interpreter.c:539
jl_toplevel_eval_body at /build/source/src/interpreter.c:511
jl_toplevel_eval_flex at /build/source/src/toplevel.c:571
jl_toplevel_eval_in at /build/source/src/builtins.c:496
eval at ./boot.jl:235
unknown function (ip: 0x7f93689db67f)
jl_call_fptr_internal at /build/source/src/julia_internal.h:339 [inlined]
jl_call_method_internal at /build/source/src/julia_internal.h:358 [inlined]
jl_apply_generic at /build/source/src/gf.c:1926
_start at ./client.jl:417
unknown function (ip: 0x7f9368a2d4d8)
jl_call_fptr_internal at /build/source/src/julia_internal.h:339 [inlined]
jl_call_method_internal at /build/source/src/julia_internal.h:358 [inlined]
jl_apply_generic at /build/source/src/gf.c:1926
Segmentation fault
```

nix-info:
```
system: "x86_64-linux", multi-user?: yes, version: nix-env (Nix) 1.11.16, channels(root): "nixos-18.03pre126729.2e4aded3669", nixpkgs: /nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs
```
