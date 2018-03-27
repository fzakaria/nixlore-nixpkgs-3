From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Openclonk 8.1
Date: Tue, 27 Mar 2018 11:07:16 +0000
Message-ID: <37908.c376485722@nixpkgs.nixlore.dev>
In-Reply-To: <37908@nixpkgs.nixlore.dev>
References: <37908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37908#issuecomment-376485722
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.37908&attempt_id=e1720b79-0bf6-4966-a5d9-71b6049357d3)

Attempted: openclonk

Partial log (click to expand)
```
  if (!scale[0]) scale[0] = 10; if (!scale[1]) scale[1] = 10;
  ^~
/build/openclonk-release-8.1-src/src/landscape/C4MapScriptAlgo.cpp:376:32: note: ...this statement, but the latter is misleadingly indented as if it were guarded by the 'if'
  if (!scale[0]) scale[0] = 10; if (!scale[1]) scale[1] = 10;
                                ^~
[ 12%] Linking CXX static library liblibopenclonk.a
[ 12%] Built target libopenclonk
make: *** [Makefile:152: all] Error 2
builder for '/nix/store/il84z1072fccxl9ffnd6iv5y0vja9qrh-openclonk-8.1.drv' failed with exit code 2
[31;1merror:[0m build of '/nix/store/il84z1072fccxl9ffnd6iv5y0vja9qrh-openclonk-8.1.drv' failed
```
