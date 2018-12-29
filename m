From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildRustCrate can cause huge closures
Date: Sat, 29 Dec 2018 05:52:54 +0000
Message-ID: <53026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53026
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Packages built with `buildRustCrate`/carnix contain a `lib` directory, which may contain files that reference many dependencies that are not needed at runtime. In my case, I have a dependency that uses CMake, which ends up pulling in `gcc` and `rustc`, as shown below:

```
/nix/store/8114klmg9g1s2haflfn9xs8hynfbz65h-rust_audio_server-0.3.0
╚═══lib/link: …-1.1.7/lib.-L native=/nix/store/i659rb63a87g5ksv8kslwq4w37issnga-rust_grpcio-sys-0.4.1/lib/grpci…
    => /nix/store/i659rb63a87g5ksv8kslwq4w37issnga-rust_grpcio-sys-0.4.1
    ╚═══lib/grpcio-sys.out/build/CMakeCache.txt: …COMPILER_AR:FILEPATH=/nix/store/sx0r6vg0xfn53437cxi15l79drzcz6jr-gcc-7.3.0/bin/gcc-ar..//A wrapp…
        => /nix/store/sx0r6vg0xfn53437cxi15l79drzcz6jr-gcc-7.3.0
```

```
/nix/store/8114klmg9g1s2haflfn9xs8hynfbz65h-rust_audio_server-0.3.0
╚═══lib/link: …-1.1.7/lib.-L native=/nix/store/i659rb63a87g5ksv8kslwq4w37issnga-rust_grpcio-sys-0.4.1/lib/grpci…
    => /nix/store/i659rb63a87g5ksv8kslwq4w37issnga-rust_grpcio-sys-0.4.1
    ╚═══lib/grpcio-sys.out/build/CMakeFiles/3.12.1/CMakeCCompiler.cmake: …IT_LINK_DIRECTORIES "/nix/store/blllhz96dyddlrmipjsniipb072nxh61-rustc-1.31.0/lib;/nix/store/799…
        => /nix/store/blllhz96dyddlrmipjsniipb072nxh61-rustc-1.31.0
```

I assume some of the files in the `lib` directory are needed when building dependent packages, but they should probably be moved to a separate output to prevent them from becoming part of the runtime closure.

I have been working around this by deleting the lib directory in my executable package, which makes the closure many times smaller.

cc @P-E-Meunier

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53026
