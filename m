From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rust-cbindgen: 0.8.7 -> 0.9.0
Date: Sun, 04 Aug 2019 13:37:28 +0000
Message-ID: <65856.c518004467@nixpkgs.nixlore.dev>
In-Reply-To: <65856@nixpkgs.nixlore.dev>
References: <65856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65856#issuecomment-518004467
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

thanks a nix-review on this failed with:
```
  warning: build failed, waiting for other jobs to finish...
  error: build failed
  make[3]: *** [/build/firefox-68.0.1/config/makefiles/rust.mk:240: force-cargo-library-build] Error 101
  make[3]: Leaving directory '/build/firefox-68.0.1/obj-x86_64-pc-linux-gnu/toolkit/library/rust'
  make[2]: *** [/build/firefox-68.0.1/config/recurse.mk:74: toolkit/library/rust/target] Error 2
  make[2]: Leaving directory '/build/firefox-68.0.1/obj-x86_64-pc-linux-gnu'
  make[1]: *** [/build/firefox-68.0.1/config/recurse.mk:34: compile] Error 2
  make[1]: Leaving directory '/build/firefox-68.0.1/obj-x86_64-pc-linux-gnu'
  make: *** [/build/firefox-68.0.1/config/rules.mk:413: default] Error 2
cannot build derivation '/nix/store/1dl3giwjrkqs0i97zj5vrz7j3vw1ynqa-firefox-68.0.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8z97acy8gmwknvm6zdilx78zkhz8impj-icedtea-web-1.7.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/388pqgq3mrixh8vwhin7kr8r6l7hgfmn-mozplugger-2.1.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wys7zmm72ca67v7s3rw6dff9b5257i5y-slimerjs-1.0.0.drv': 1 dependencies couldn't be built
note: keeping build directory '/tmp/nix-build-firefox-esr-unwrapped-68.0.1esr.drv-0'
builder for '/nix/store/6cx1xjnl891kl0vp3r8bs6hpc5jfkr6y-firefox-esr-unwrapped-68.0.1esr.drv' failed with exit code 2; last 10 log lines:
                                                 ^~~~~~~~~~~
  In file included from /build/firefox-68.0.1/obj-x86_64-pc-linux-gnu/js/src/jit/Unified_cpp_js_src_jit8.cpp:38:0:
  /build/firefox-68.0.1/js/src/jit/Recover.cpp:310:11: note: 'result' was declared here
     int32_t result;
             ^~~~~~
  make[3]: Leaving directory '/build/firefox-68.0.1/obj-x86_64-pc-linux-gnu/js/src/jit'
  make[2]: Leaving directory '/build/firefox-68.0.1/obj-x86_64-pc-linux-gnu'
  make[1]: *** [/build/firefox-68.0.1/config/recurse.mk:34: compile] Error 2
  make[1]: Leaving directory '/build/firefox-68.0.1/obj-x86_64-pc-linux-gnu'
  make: *** [/build/firefox-68.0.1/config/rules.mk:413: default] Error 2
cannot build derivation '/nix/store/568gn8rlvi9s98ryrr4jkqhbv534gax6-firefox-68.0.1esr.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0f569hyghni6pnnfm1n96iagajv7gp94-conkeror-1.0.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/477yqn814mihn16cfs13wbd26lwj8gki-env.drv': 6 dependencies couldn't be built
[3 built (2 failed), 61 copied (1958.4 MiB), 885.1 MiB DL]
error: build of '/nix/store/477yqn814mihn16cfs13wbd26lwj8gki-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/65856
6 package failed to build:
conkeror-unwrapped firefox-esr-68-unwrapped xulrunner icedtea_web mozplugger slimerjs

1 package were build:
rust-cbindgen

[0.0 MiB DL]
error: build log of '/nix/store/0f569hyghni6pnnfm1n96iagajv7gp94-conkeror-1.0.4.drv' is not available
[0.0 MiB DL]
error: build log of '/nix/store/8z97acy8gmwknvm6zdilx78zkhz8impj-icedtea-web-1.7.1.drv' is not available
[0.0 MiB DL]
error: build log of '/nix/store/388pqgq3mrixh8vwhin7kr8r6l7hgfmn-mozplugger-2.1.6.drv' is not available
[0.0 MiB DL]
error: build log of '/nix/store/wys7zmm72ca67v7s3rw6dff9b5257i5y-slimerjs-1.0.0.drv' is not available
$ nix-shell /home/teto/.cache/nix-review/pr-65856/shell.nix

```
