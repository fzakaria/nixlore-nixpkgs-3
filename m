From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_10: init at rc2
Date: Thu, 06 Feb 2020 10:03:53 +0000
Message-ID: <78482.c582827251@nixpkgs.nixlore.dev>
In-Reply-To: <78482@nixpkgs.nixlore.dev>
References: <78482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78482#issuecomment-582827251
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We still have substitution warnings:
```
$ grep 'substituteStream(): WARNING' llvmPackages_10.log
substituteStream(): WARNING: pattern 'set(_install_rpath "@loader_path/../lib" ${extra_libdir})' doesn't match anything in file 'cmake/modules/AddLLVM.cmake'
substituteStream(): WARNING: pattern '${_IMPORT_PREFIX}/lib/libLLVM-' doesn't match anything in file '/nix/store/79zq8l1qcm5r84cisrxpvpx9la6zw903-llvm-10.0.0-branch/lib/cmake/llvm/LLVMExports-release.cmake'
substituteStream(): WARNING: pattern 'set(_install_rpath "@loader_path/../lib" ${extra_libdir})' doesn't match anything in file 'cmake/modules/AddLLVM.cmake'
substituteStream(): WARNING: pattern '${_IMPORT_PREFIX}/lib/libLLVM-' doesn't match anything in file '/nix/store/6rlai6s32kw01b5c56sjn8nx0z1w94lp-llvm-10.0.0-branch/lib/cmake/llvm/LLVMExports-release.cmake'
```
