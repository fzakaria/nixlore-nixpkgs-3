From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] zig: upgrade to 0.6.0
Date: Mon, 20 Jul 2020 08:48:16 +0000
Message-ID: <85183.c660893745@nixpkgs.nixlore.dev>
In-Reply-To: <85183@nixpkgs.nixlore.dev>
References: <85183@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85183#issuecomment-660893745
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andrewrk Build fails on darwin:
```sh
/private/var/folders/wf/qxrs82v946n91pb5s71n3dy80000gp/T/nix-build-zig-0.6.0.drv-0/source/src/os.cpp:1105:9: error: use of undeclared identifier 'futimens'
    if (futimens(file, times) == -1) {
        ^
1 error generated.
make[2]: *** [CMakeFiles/zigcompiler.dir/build.make:304: CMakeFiles/zigcompiler.dir/src/os.cpp.o] Error 1
make[2]: *** Waiting for unfinished jobs....
make[1]: *** [CMakeFiles/Makefile2:225: CMakeFiles/zigcompiler.dir/all] Error 2
make: *** [Makefile:150: all] Error 2
builder for '/nix/store/b7w0k884rcg5f0nlwm1jahxazgiillbw-zig-0.6.0.drv' failed with exit code 2
error: build of '/nix/store/b7w0k884rcg5f0nlwm1jahxazgiillbw-zig-0.6.0.drv' failed
```
My macOS version:
```sh
$ sw_vers -productVersion
10.13.6
```
According to https://ziglang.org/#Support-Table, macOS 10.13+ is supported.
