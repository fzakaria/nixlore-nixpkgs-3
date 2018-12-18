From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] firefox{-esr,-bin,}: update to 64.0, 60.4.0esr
Date: Tue, 18 Dec 2018 00:56:55 +0000
Message-ID: <51863.c448056090@nixpkgs.nixlore.dev>
In-Reply-To: <51863@nixpkgs.nixlore.dev>
References: <51863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51863#issuecomment-448056090
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've started with syncing both expressions on a new branch: https://github.com/NixOS/nixpkgs/tree/release-18.09-firefox64

Gave up for now because I ran into this weird error:

```
layout/style/nsCSSPropsGenerated.inc.stub
/tmp/nix-build-firefox-unwrapped-64.0.drv-0/firefox-64.0/obj-x86_64-pc-linux-gnu/_virtualenvs/init/bin/python -m mozbuild.action.file_generate /tmp/nix-build-firefox-unwrapped-64.0.drv-0/firefox-64.0/layout/style/GenerateCSSPropsGenerated.py generate nsCSSPropsGenerated.inc .deps/nsCSSPropsGenerated.inc.pp .deps/nsCSSPropsGenerated.inc.stub ServoCSSPropList.py
layout/style/ServoStyleConsts.h.stub
/tmp/nix-build-firefox-unwrapped-64.0.drv-0/firefox-64.0/obj-x86_64-pc-linux-gnu/_virtualenvs/init/bin/python -m mozbuild.action.file_generate /tmp/nix-build-firefox-unwrapped-64.0.drv-0/firefox-64.0/layout/style/GenerateServoStyleConsts.py generate ServoStyleConsts.h .deps/ServoStyleConsts.h.pp .deps/ServoStyleConsts.h.stub /tmp/nix-build-firefox-unwrapped-64.0.drv-0/firefox-64.0/servo/components/style/cbindgen.toml
make[4]: Leaving directory '/tmp/nix-build-firefox-unwrapped-64.0.drv-0/firefox-64.0/obj-x86_64-pc-linux-gnu/config/makefiles/xpidl'
make[4]: write error: stdout
make[3]: *** [Makefile:15: export] Error 1
make[3]: Leaving directory '/tmp/nix-build-firefox-unwrapped-64.0.drv-0/firefox-64.0/obj-x86_64-pc-linux-gnu/xpcom/xpidl'
make[2]: *** [/tmp/nix-build-firefox-unwrapped-64.0.drv-0/firefox-64.0/config/recurse.mk:101: xpcom/xpidl/export] Error 2
../../config/nsinstall -R -m 644 'nsCSSPropertyID.h' '../../dist/include'
../../config/nsinstall -R -m 644 'ServoCSSPropList.h' '../../dist/include/mozilla'
../../config/nsinstall -R -m 644 'ServoStyleConsts.h' '../../dist/include/mozilla'
make[3]: Leaving directory '/tmp/nix-build-firefox-unwrapped-64.0.drv-0/firefox-64.0/obj-x86_64-pc-linux-gnu/layout/style'
touch ipdl.track
make[3]: Leaving directory '/tmp/nix-build-firefox-unwrapped-64.0.drv-0/firefox-64.0/obj-x86_64-pc-linux-gnu/ipc/ipdl'
make[2]: Leaving directory '/tmp/nix-build-firefox-unwrapped-64.0.drv-0/firefox-64.0/obj-x86_64-pc-linux-gnu'
make[1]: *** [/tmp/nix-build-firefox-unwrapped-64.0.drv-0/firefox-64.0/config/recurse.mk:34: export] Error 2
make[1]: Leaving directory '/tmp/nix-build-firefox-unwrapped-64.0.drv-0/firefox-64.0/obj-x86_64-pc-linux-gnu'
make: *** [/tmp/nix-build-firefox-unwrapped-64.0.drv-0/firefox-64.0/config/rules.mk:431: default] Error 2
builder for '/nix/store/a0axjwjah3hmrvsss47yrayww0v15rmj-firefox-unwrapped-64.0.drv' failed with exit code 2
cannot build derivation '/nix/store/jl7yv32d85km74zhjqnad9nrl83qksvq-firefox-64.0.drv': 1 dependencies couldn't be built
error: build of '/nix/store/jl7yv32d85km74zhjqnad9nrl83qksvq-firefox-64.0.drv' failed
```
