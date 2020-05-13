From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Deno: init at 1.0.0
Date: Wed, 13 May 2020 18:21:28 +0000
Message-ID: <87653.c628164357@nixpkgs.nixlore.dev>
In-Reply-To: <87653@nixpkgs.nixlore.dev>
References: <87653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87653#issuecomment-628164357
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Built `1.0.0-rc3` on a raspberry pi4 aarm64. Failed compiling the debug release for testing...

```
[~/projects/nixpkgs]$ uname -rmo
4.19.113-v8+ aarch64 GNU/Linux

[~/projects/nixpkgs]$ git status
On branch deno_release
Your branch is up to date with 'origin/deno_release'.

nothing to commit, working tree clean
[~/projects/nixpkgs]$ nix-env -f . -iA deno
...
Finished release [optimized] target(s) in 45m 19s
running tests
...
   Compiling dprint-plugin-typescript v0.17.2
error: could not compile `deno`.

Caused by:
  process didn't exit successfully: `rustc --crate-name deno --edition=2018 cli/main.rs --error-format=json --json=diagnostic-rendered-ansi --emit=dep-info,link -C debuginfo=2 --test -C metadata=f817e861d9945b11 -C extra-filename=-f817e861d9945b11 --out-dir /build/source/target/debug/deps -C linker=/nix/store/9niqfb3kk208ys9ydlq0fwbw98an0106-gcc-wrapper-9.3.0/bin/cc -C incremental=/build/source/target/debug/incremental -L dependency=/build/source/target/debug/deps --extern atty=/build/source/target/debug/deps/libatty-fef2dfa6c65b2b05.rlib --extern base64=/build/source/target/debug/deps/libbase64-b66c018463dbdc5d.rlib --extern byteorder=/build/source/target/debug/deps/libbyteorder-14946c13985e5c43.rlib --extern bytes=/build/source/target/debug/deps/libbytes-3a19f65365565239.rlib --extern clap=/build/source/target/debug/deps/libclap-fab552898178d016.rlib --extern deno_core=/build/source/target/debug/deps/libdeno_core-eec10ff8e7186357.rlib --extern deno_typescript=/build/source/target/debug/deps/libdeno_typescript-f3d5e548f31ddf87.rlib --extern dirs=/build/source/target/debug/deps/libdirs-1a2763926d6b4555.rlib --extern dlopen=/build/source/target/debug/deps/libdlopen-8b686741c2fc7c9c.rlib --extern dprint_plugin_typescript=/build/source/target/debug/deps/libdprint_plugin_typescript-727af653de5d9a20.rlib --extern futures=/build/source/target/debug/deps/libfutures-8cc9414c094d8fe9.rlib --extern glob=/build/source/target/debug/deps/libglob-fb75bf7343f74590.rlib --extern http=/build/source/target/debug/deps/libhttp-d9f8e41936a099ae.rlib --extern indexmap=/build/source/target/debug/deps/libindexmap-8fd98f84d65052fd.rlib --extern lazy_static=/build/source/target/debug/deps/liblazy_static-78a882cda67724e7.rlib --extern libc=/build/source/target/debug/deps/liblibc-e9541b678dbfad84.rlib --extern log=/build/source/target/debug/deps/liblog-55477e12cb4993f5.rlib --extern nix=/build/source/target/debug/deps/libnix-cee17f0a5c51c5ed.rlib --extern notify=/build/source/target/debug/deps/libnotify-632450b49db22219.rlib --extern os_pipe=/build/source/target/debug/deps/libos_pipe-824e577dd9b8e596.rlib --extern pty=/build/source/target/debug/deps/libpty-08ab54bbad4668dc.rlib --extern rand=/build/source/target/debug/deps/librand-adbbdab05878a290.rlib --extern regex=/build/source/target/debug/deps/libregex-41f9a317bbe47bfc.rlib --extern reqwest=/build/source/target/debug/deps/libreqwest-0b9660a552e603e9.rlib --extern ring=/build/source/target/debug/deps/libring-4f9ee9a4e08abf4f.rlib --extern rustyline=/build/source/target/debug/deps/librustyline-03df85814a954098.rlib --extern semver_parser=/build/source/target/debug/deps/libsemver_parser-c4ac13c406950709.rlib --extern serde=/build/source/target/debug/deps/libserde-6c179e6aa0cf0be6.rlib --extern serde_derive=/build/source/target/debug/deps/libserde_derive-a375412b8641c0bb.so --extern serde_json=/build/source/target/debug/deps/libserde_json-681390485c994dd9.rlib --extern sourcemap=/build/source/target/debug/deps/libsourcemap-565dac8c2f7bce31.rlib --extern swc_ecma_visit=/build/source/target/debug/deps/libswc_ecma_visit-8a4cacbd2e599034.rlib --extern sys_info=/build/source/target/debug/deps/libsys_info-31bc2aa900a92b31.rlib --extern tempfile=/build/source/target/debug/deps/libtempfile-715d22f8d7133d77.rlib --extern termcolor=/build/source/target/debug/deps/libtermcolor-8ef38709a6a99f87.rlib --extern tokio=/build/source/target/debug/deps/libtokio-e0455fd5c68b48f4.rlib --extern tokio_rustls=/build/source/target/debug/deps/libtokio_rustls-c2ed0e4cf528b57d.rlib --extern tokio_tungstenite=/build/source/target/debug/deps/libtokio_tungstenite-94eb62287c55047c.rlib --extern url=/build/source/target/debug/deps/liburl-3bb84cd0761910fc.rlib --extern utime=/build/source/target/debug/deps/libutime-dbeedda2ebc15673.rlib --extern uuid=/build/source/target/debug/deps/libuuid-3de8d11cd89a3839.rlib --extern walkdir=/build/source/target/debug/deps/libwalkdir-cf93ac4e794571bd.rlib --extern warp=/build/source/target/debug/deps/libwarp-1ad00a034b0d9e46.rlib --extern webpki=/build/source/target/debug/deps/libwebpki-2139cec367d30e34.rlib --extern webpki_roots=/build/source/target/debug/deps/libwebpki_roots-14888243df210182.rlib -L /build/source/target/debug/gn_out/obj -L native=/build/source/target/debug/build/ring-4e45ae99a72a8bd2/out -L native=/build/source/target/debug/build/sys-info-5d538328efc1bf0e/out` (signal: 9, SIGKILL: kill)
warning: build failed, waiting for other jobs to finish...
error: build failed
builder for '/nix/store/5jvzz27wsgi6ky6g3vj8qm86njbd8zm2-deno-1.0.0-rc3.drv' failed with exit code 101
error: build of '/nix/store/5jvzz27wsgi6ky6g3vj8qm86njbd8zm2-deno-1.0.0-rc3.drv' failed
```

`(signal: 9, SIGKILL: kill)` is pretty odd.
I'll try build again without the tests.

Probably best not to build compile heavy programs directly on the arm device. I need to try compile for `aarm64` on my `x86_64` machine but my libvirt doesn't show UEFI mode...

---

Without checks works fine.

```
   Compiling dprint-plugin-typescript v0.17.2
    Finished release [optimized] target(s) in 45m 06s
installing
post-installation fixup
shrinking RPATHs of ELF executables and libraries in /nix/store/ncd9m5sb8n3k3vmvq8nrbyssyllzgcsj-deno-1.0.0-rc3
shrinking /nix/store/ncd9m5sb8n3k3vmvq8nrbyssyllzgcsj-deno-1.0.0-rc3/lib/libtest_plugin.so
shrinking /nix/store/ncd9m5sb8n3k3vmvq8nrbyssyllzgcsj-deno-1.0.0-rc3/bin/hyper_hello
shrinking /nix/store/ncd9m5sb8n3k3vmvq8nrbyssyllzgcsj-deno-1.0.0-rc3/bin/deno
strip is /nix/store/rkj5n3p7v7mff4j4n6f2nld7mpfb550r-binutils-2.31.1/bin/strip
stripping (with command strip and flags -S) in /nix/store/ncd9m5sb8n3k3vmvq8nrbyssyllzgcsj-deno-1.0.0-rc3/lib  /nix/store/ncd9m5sb8n3k3vmvq8nrbyssyllzgcsj-deno-1.0.0-rc3/bin
patching script interpreter paths in /nix/store/ncd9m5sb8n3k3vmvq8nrbyssyllzgcsj-deno-1.0.0-rc3
checking for references to /build/ in /nix/store/ncd9m5sb8n3k3vmvq8nrbyssyllzgcsj-deno-1.0.0-rc3...
building '/nix/store/n80ma4ch0cps0xs3h55bqr824p4hy0jk-user-environment.drv'...
created 39 symlinks in user environment
```

Maybe just a timeout issue? Could also disable checks if not `x86_64-linux`
