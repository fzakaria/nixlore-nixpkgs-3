From: "winpat" <winpat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termshark: init at 1.0.0
Date: Tue, 30 Apr 2019 07:43:26 +0000
Message-ID: <60417.c487849856@nixpkgs.nixlore.dev>
In-Reply-To: <60417@nixpkgs.nixlore.dev>
References: <60417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60417#issuecomment-487849856
X-GitHub-Login: winpat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am somewhat confused. In goBuildModule the copying of the compiled go binaries happens in the installPhase. So I would assume that the binaries are accessible in the postFixup phase. The `$out` directory however remains empty...

I have injected `ls -al` prior to `wrapProgram` to verify that the directory is indeed empty:
```
installing
post-installation fixup
find: '/nix/store/8jdw0aws8hmp23c9c0y87b270id70hxk-termshark-1.0.0/bin': No such file or directory
shrinking RPATHs of ELF executables and libraries in /nix/store/8jdw0aws8hmp23c9c0y87b270id70hxk-termshark-1.0.0
strip is /nix/store/1kl6ms8x56iyhylb2r83lq7j3jbnix7w-binutils-2.31.1/bin/strip
patching script interpreter paths in /nix/store/8jdw0aws8hmp23c9c0y87b270id70hxk-termshark-1.0.0
checking for references to /build/ in /nix/store/8jdw0aws8hmp23c9c0y87b270id70hxk-termshark-1.0.0...
total 41
drwxr-xr-x  2 nixbld nixbld   2 Apr 30 07:28 .
drwxrwxr-t 91 nobody nixbld 102 Apr 30 07:28 ..

Builder called die: Cannot wrap '/nix/store/8jdw0aws8hmp23c9c0y87b270id70hxk-termshark-1.0.0/bin/termshark' because it is not an executable file
Backtrace:
7 assertExecutable /nix/store/2j5wxs045w8svy2494hh1p8y1d3ah8ak-hook/nix-support/setup-hook
143 wrapProgram /nix/store/2j5wxs045w8svy2494hh1p8y1d3ah8ak-hook/nix-support/setup-hook
100 _callImplicitHook /nix/store/v0kpr6h52a8wl07krzm65p3r74cpvmra-stdenv-linux/setup
117 _eval /nix/store/v0kpr6h52a8wl07krzm65p3r74cpvmra-stdenv-linux/setup
44 runHook /nix/store/v0kpr6h52a8wl07krzm65p3r74cpvmra-stdenv-linux/setup
1195 fixupPhase /nix/store/v0kpr6h52a8wl07krzm65p3r74cpvmra-stdenv-linux/setup
1311 genericBuild /nix/store/v0kpr6h52a8wl07krzm65p3r74cpvmra-stdenv-linux/setup
2 main /nix/store/9krlzvny65gdc8s7kpb6lkx8cd02c25b-default-builder.sh

builder for '/nix/store/f4rn852np6wry0r8ylligspwkw79n3z0-termshark-1.0.0.drv' failed with exit code 1
error: build of '/nix/store/f4rn852np6wry0r8ylligspwkw79n3z0-termshark-1.0.0.drv' failed
shell-init: error retrieving current directory: getcwd: cannot access parent directories: No such file or directory
```

Maybe someone can give me a hint on where my error is?
