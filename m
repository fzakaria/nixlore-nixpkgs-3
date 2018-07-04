From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boomerang: 2018-01-18 -> 2018-07-03
Date: Wed, 04 Jul 2018 02:08:57 +0000
Message-ID: <42965.c402342033@nixpkgs.nixlore.dev>
In-Reply-To: <42965@nixpkgs.nixlore.dev>
References: <42965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42965#issuecomment-402342033
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.42965&attempt_id=0630e576-e746-4312-8cd7-3261752266d3)

Attempted: boomerang

Partial log (click to expand)
```
            ^
/tmp/nix-build-boomerang-0.4.0-alpha-2018-07-03.drv-0/source/src/boomerang/util/Log.h:202:13: note: candidate template ignored: could not match 'shared_ptr<type-parameter-0-0>' against 'unsigned long'
    QString collectArg(const QString& msg, const std::shared_ptr<T>& arg) { return msg.arg(arg->toString()); }
            ^
1 error generated.
make[2]: *** [src/boomerang/CMakeFiles/boomerang.dir/build.make:89: src/boomerang/CMakeFiles/boomerang.dir/codegen/CCodeGenerator.cpp.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:157: src/boomerang/CMakeFiles/boomerang.dir/all] Error 2
make: *** [Makefile:130: all] Error 2
builder for '/nix/store/h35ldvjkmykxyw3832pc43hjaxbj13n2-boomerang-0.4.0-alpha-2018-07-03.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/h35ldvjkmykxyw3832pc43hjaxbj13n2-boomerang-0.4.0-alpha-2018-07-03.drv' failed
```
