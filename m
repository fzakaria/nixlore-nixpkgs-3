From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_10: init at rc2
Date: Sat, 08 Feb 2020 11:29:39 +0000
Message-ID: <78482.c583728154@nixpkgs.nixlore.dev>
In-Reply-To: <78482@nixpkgs.nixlore.dev>
References: <78482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78482#issuecomment-583728154
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The second warning still persists, it is a post-install one.
```
-- Installing: /nix/store/j6aiqp4wbpihz37i328miqaxcmjwacnz-llvm-10.0.0rc1/lib/cmake/llvm/./FindSphinx.cmake
-- Installing: /nix/store/j6aiqp4wbpihz37i328miqaxcmjwacnz-llvm-10.0.0rc1/lib/cmake/llvm/./TableGen.cmake
-- Installing: /nix/store/j6aiqp4wbpihz37i328miqaxcmjwacnz-llvm-10.0.0rc1/lib/cmake/llvm/./CheckLinkerFlag.cmake
Moving /nix/store/j6aiqp4wbpihz37i328miqaxcmjwacnz-llvm-10.0.0rc1/lib/libLLVM.dylib to /nix/store/6k88d6fnsmpg1f3w0pw5d0fy4pbwddia-llvm-10.0.0rc1-lib/lib/libLLVM.dylib
rmdir: failed to remove '/nix/store/j6aiqp4wbpihz37i328miqaxcmjwacnz-llvm-10.0.0rc1/lib': Directory not empty
substituteStream(): WARNING: pattern '${_IMPORT_PREFIX}/lib/libLLVM-' doesn't match anything in file '/nix/store/j6aiqp4wbpihz37i328miqaxcmjwacnz-llvm-10.0.0rc1/lib/cmake/llvm/LLVMExports-release.cmake'
post-installation fixup
strip is /nix/store/3r6f4xmm27yd1ak0i65i50jnazd26rhj-cctools-binutils-darwin-927.0.2/bin/strip
stripping (with command strip and flags -S) in /nix/store/j6aiqp4wbpihz37i328miqaxcmjwacnz-llvm-10.0.0rc1/lib  /nix/store/j6aiqp4wbpihz37i328miqaxcmjwacnz-llvm-10.0.0rc1/bin
patching script interpreter paths in /nix/store/j6aiqp4wbpihz37i328miqaxcmjwacnz-llvm-10.0.0rc1
strip is /nix/store/3r6f4xmm27yd1ak0i65i50jnazd26rhj-cctools-binutils-darwin-927.0.2/bin/strip
patching script interpreter paths in /nix/store/x4sdy3wwlmqsnk3qkm203s3g7cdljvf4-llvm-10.0.0rc1-python
rewriting symlink /nix/store/6k88d6fnsmpg1f3w0pw5d0fy4pbwddia-llvm-10.0.0rc1-lib/lib/libLLVM-10.0.0.dylib to be relative to /nix/store/6k88d6fnsmpg1f3w0pw5d0fy4pbwddia-llvm-10.0.0rc1-lib
```

It is this one:
```
llvm.nix:140:      --replace "\''${_IMPORT_PREFIX}/lib/libLLVM-" "$lib/lib/libLLVM-"
```
It is only triggered for `enableSharedLibraries`, but it is _not_ Darwin-specific. You should be able to reproduce.

Note: There is also the `rmdir: failed to remove` which makes me uneasy.
