From: "rizary" <rizary@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rustc with musl target
Date: Thu, 03 Dec 2020 13:57:43 +0000
Message-ID: <71195.c738010181@nixpkgs.nixlore.dev>
In-Reply-To: <71195@nixpkgs.nixlore.dev>
References: <71195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71195#issuecomment-738010181
X-GitHub-Login: rizary
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@petabyteboy thank you! so I have use `rustPackages_1_45` but still got this error:

```
error: cannot produce dylib for `rustc_driver v0.0.0 (/tmp/nix-build-rustc-1.45.2-x86_64-unknown-linux-musl.drv-0/rustc-1.45.2-src/src/librustc_driver)` as the target `x86_64-unknown-linux-musl` does not support these crate types
command did not execute successfully: "/nix/store/9n9adic3pfzixw5dcfavv18z257ri62j-cargo-1.45.2/bin/cargo" "build" "--target" "x86_64-unknown-linux-musl" "-Zdual-proc-macros" "-Zbinary-dep-depinfo" "-j" "1" "--release" "--frozen" "--features" " llvm" "--manifest-path" "/tmp/nix-build-rustc-1.45.2-x86_64-unknown-linux-musl.drv-0/rustc-1.45.2-src/src/rustc/Cargo.toml" "--message-format" "json-render-diagnostics"
expected success, got: exit code: 101
failed to run: /tmp/nix-build-rustc-1.45.2-x86_64-unknown-linux-musl.drv-0/rustc-1.45.2-src/build/bootstrap/debug/bootstrap build --jobs 1
Build completed unsuccessfully in 2:26:19
make: *** [Makefile:18: all] Error 1
```

Now I'm still building the package again (compiling `rustc` every time I failed is really tedious :p)

I'll let you know the progress.
