From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_10: init at rc2
Date: Sat, 08 Feb 2020 10:42:23 +0000
Message-ID: <78482.c583724936@nixpkgs.nixlore.dev>
In-Reply-To: <78482@nixpkgs.nixlore.dev>
References: <78482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78482#issuecomment-583724936
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DieGoldeneEnte Looks like one failure is gone (I shall look at the other later)

- before
```
patching sources
substituteStream(): WARNING: pattern 'set(_install_rpath "@loader_path/../lib" ${extra_libdir})' doesn't match anything in file 'cmake/modules/AddLLVM.cmake'
patching file tools/llvm-config/llvm-config.cpp
Hunk #1 succeeded at 344 (offset 11 lines).
patching script interpreter paths in test/BugPoint/compile-custom.ll.py
test/BugPoint/compile-custom.ll.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/ygjs48z5lq47rv7blv66c1s6f297azgl-python-2.7.17/bin/python"
configuring
fixing cmake files...
```

- after
```
patching sources
patching file tools/llvm-config/llvm-config.cpp
Hunk #1 succeeded at 344 (offset 11 lines).
patching script interpreter paths in test/BugPoint/compile-custom.ll.py
test/BugPoint/compile-custom.ll.py: interpreter directive changed from "/usr/bin/env python" to "/nix/store/3387v9hkbwyb4jwjkilh21zzn60yljvz-python-2.7.17/bin/python"
configuring
fixing cmake files...
```
