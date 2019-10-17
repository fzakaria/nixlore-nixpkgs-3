From: "nomeata" <nomeata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wasmtime: 0.1.0 -> 20190521
Date: Thu, 17 Oct 2019 17:26:20 +0000
Message-ID: <62953.c543278701@nixpkgs.nixlore.dev>
In-Reply-To: <62953@nixpkgs.nixlore.dev>
References: <62953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62953#issuecomment-543278701
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It has, but the `darwin` build still fails
```
  = note: Undefined symbols for architecture x86_64:
            "_utimensat", referenced from:
                wasi_common::sys::unix::hostcalls_impl::fs::path_filestat_set_times::h9202e1bd89d768f0 in wasi_common-373cfd6ebb1545cd.wasi_common.av4m7sfr-cgu.5.rcgu.o
            "_futimens", referenced from:
                wasi_common::sys::unix::hostcalls_impl::fs::fd_filestat_set_times::hd2eb8b4bd780a131 in wasi_common-373cfd6ebb1545cd.wasi_common.av4m7sfr-cgu.5.rcgu.o
          ld: symbol(s) not found for architecture x86_64
          clang-7: error: linker command failed with exit code 1 (use -v to see invocation)
```
