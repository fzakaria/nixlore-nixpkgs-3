From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Initial WebAssembly/WASI cross-compilation support
Date: Sun, 14 Apr 2019 23:53:00 +0000
Message-ID: <56555.c483069485@nixpkgs.nixlore.dev>
In-Reply-To: <56555@nixpkgs.nixlore.dev>
References: <56555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56555#issuecomment-483069485
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OK there's something going on with the resource dir location:
```
    wasm32-unknown-wasi-wasm-ld: error: cannot open /nix/store/pd1k38vmmd8z2j88wlyzphf1nsr8q5fj-wasm32-unknown-wasi-clang-wrapper-8.0.0/resource-root/lib/wasi/libclang_rt.builtins-wasm32.a: No such file or directory
    clang-8: error: lld command failed with exit code 1 (use -v to see invocation)
```

https://github.com/llvm-mirror/clang/blob/a03da8be08a208122e292016cb6cea1f30229677/lib/Driver/ToolChain.cpp#L360

would explain the `/resource-root/lib/wasi/libclang_rt.builtins-wasm32.a` it tries and fails to find things at. But it turns out it's at `lib/wasm`.
