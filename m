From: "toonn" <toonn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qtwebengine does not build on darwin
Date: Mon, 09 Nov 2020 11:21:25 +0000
Message-ID: <36932.c723950669@nixpkgs.nixlore.dev>
In-Reply-To: <36932@nixpkgs.nixlore.dev>
References: <36932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36932#issuecomment-723950669
X-GitHub-Login: toonn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On latest unstable I'm also still seeing this, my log continues like this from where kfiz's stopped:
```
/nix/store/ng34kqybg1478g13i1kfa7328bx8q0mm-qtbase-5.12.7-dev/mkspecs/features/mac/default_post.prf:5: 'xcodeSDKInfo' is not a recognized replace function.
building
build flags: -j8 -l8 SHELL=/nix/store/8i9kyqfxhk2s9dzx32x0sgdk7kyx9wjc-bash-4.4-p23/bin/bash
make: Nothing to be done for 'first'.
running tests
no test target found in ninja, doing nothing
installing
install flags: SHELL=/nix/store/8i9kyqfxhk2s9dzx32x0sgdk7kyx9wjc-bash-4.4-p23/bin/bash install
make: Nothing to be done for 'install'.
post-installation fixup
find: '/nix/store/g42srfws3x5k8qqljfnrv5xq4w88fqjr-qtwebengine-5.12.7-bin': No such file or directory
[repeated many times]
find: '/nix/store/g42srfws3x5k8qqljfnrv5xq4w88fqjr-qtwebengine-5.12.7-bin': No such file or directory
strip is /nix/store/abvn3wi9va3p9djgjw214a1ggrxc4m69-Toolchains/XcodeDefault.xctoolchain/bin/strip
find: '/nix/store/g42srfws3x5k8qqljfnrv5xq4w88fqjr-qtwebengine-5.12.7-bin': No such file or directory
[repeated many times]
find: '/nix/store/g42srfws3x5k8qqljfnrv5xq4w88fqjr-qtwebengine-5.12.7-bin': No such file or directory
find: '/nix/store/v2jzh3nch9v0i6navkvdkhgpamsp0q6n-qtwebengine-5.12.7-dev': No such file or directory
[repeated many times]
find: '/nix/store/v2jzh3nch9v0i6navkvdkhgpamsp0q6n-qtwebengine-5.12.7-dev': No such file or directory
strip is /nix/store/abvn3wi9va3p9djgjw214a1ggrxc4m69-Toolchains/XcodeDefault.xctoolchain/bin/strip
find: '/nix/store/v2jzh3nch9v0i6navkvdkhgpamsp0q6n-qtwebengine-5.12.7-dev': No such file or directory
[repeated many times]
find: '/nix/store/v2jzh3nch9v0i6navkvdkhgpamsp0q6n-qtwebengine-5.12.7-dev': No such file or directory
strip is /nix/store/abvn3wi9va3p9djgjw214a1ggrxc4m69-Toolchains/XcodeDefault.xctoolchain/bin/strip
patching script interpreter paths in /nix/store/2h2cfmckjy2lg4fbrl32accsr95i0y89-qtwebengine-5.12.7
postPatchMkspecs
postPatchMkspecs
builder for '/nix/store/4r0bmabwqq7ink82gima3kwa4gf0jhw4-qtwebengine-5.12.7.drv' failed to produce output path '/nix/store/g42srfws3x5k8qqljfnrv5xq4w88fqjr-qtwebengine-5.12.7-bin'
cannot build derivation '/nix/store/yjmp0mwabsbf9fzp3dkcyhzxf1g1x0rk-python3.8-PyQtWebEngine-5.15.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7vcilarzdy1nz7akf8fy8311nnymmv5s-anki-2.1.15.drv': 1 dependencies couldn't be built
error: build of '/nix/store/7vcilarzdy1nz7akf8fy8311nnymmv5s-anki-2.1.15.drv' failed
```
