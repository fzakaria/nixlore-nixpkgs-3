From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] verilator: 3.900 -> 3.920
Date: Wed, 28 Feb 2018 19:06:19 +0000
Message-ID: <36083.c369347560@nixpkgs.nixlore.dev>
In-Reply-To: <36083@nixpkgs.nixlore.dev>
References: <36083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36083#issuecomment-369347560
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on aarch64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.36083&attempt_id=d9c31df0-9c7f-4304-bcf7-91ed9390c424)

Partial log (click to expand)
```
/nix/store/r26hag55c7micf8smh68zsbh8sy6q2hl-flex-2.6.4/bin/flex --version
flex 2.6.4
/nix/store/r26hag55c7micf8smh68zsbh8sy6q2hl-flex-2.6.4/bin/flex -d -oV3Lexer_pregen.yy.cpp ../verilog.l
/nix/store/g1naqig0jxakwmf8688d95xfm8xch4dm-perl-5.24.3/bin/perl ../flexfix V3PreLex <V3PreLex_pregen.yy.cpp >V3PreLex.yy.cpp
/nix/store/g1naqig0jxakwmf8688d95xfm8xch4dm-perl-5.24.3/bin/perl ../flexfix V3Lexer <V3Lexer_pregen.yy.cpp >V3Lexer.yy.cpp
g++ -I/nix/store/d83azynzk08d6ya7kzl9b1vpd83q0fwb-verilator-3.920/include -MMD -I. -I.. -I.. -I../../include -DYYDEBUG   -ggdb -DVL_DEBUG -MP  -faligned-new -fno-delete-null-pointer-checks -Wno-unused-parameter -Wno-shadow -DDEFENV_SYSTEMC=\"\" -DDEFENV_SYSTEMC_ARCH=\"\" -DDEFENV_SYSTEMC_INCLUDE=\"\" -DDEFENV_SYSTEMC_LIBDIR=\"\" -DDEFENV_VERILATOR_ROOT=\"/nix/store/d83azynzk08d6ya7kzl9b1vpd83q0fwb-verilator-3.920/share/verilator\" -Wno-char-subscripts -Wno-unused -c ../V3PreProc.cpp
g++ -I/nix/store/d83azynzk08d6ya7kzl9b1vpd83q0fwb-verilator-3.920/include -MMD -I. -I.. -I.. -I../../include -DYYDEBUG   -ggdb -DVL_DEBUG -MP  -faligned-new -fno-delete-null-pointer-checks -Wno-unused-parameter -Wno-shadow -DDEFENV_SYSTEMC=\"\" -DDEFENV_SYSTEMC_ARCH=\"\" -DDEFENV_SYSTEMC_INCLUDE=\"\" -DDEFENV_SYSTEMC_LIBDIR=\"\" -DDEFENV_VERILATOR_ROOT=\"/nix/store/d83azynzk08d6ya7kzl9b1vpd83q0fwb-verilator-3.920/share/verilator\" -Wno-char-subscripts -Wno-unused -c ../V3ParseLex.cpp
g++ -I/nix/store/d83azynzk08d6ya7kzl9b1vpd83q0fwb-verilator-3.920/include -MMD -I. -I.. -I.. -I../../include -DYYDEBUG   -ggdb -DVL_DEBUG -MP  -faligned-new -fno-delete-null-pointer-checks -Wno-unused-parameter -Wno-shadow -DDEFENV_SYSTEMC=\"\" -DDEFENV_SYSTEMC_ARCH=\"\" -DDEFENV_SYSTEMC_INCLUDE=\"\" -DDEFENV_SYSTEMC_LIBDIR=\"\" -DDEFENV_VERILATOR_ROOT=\"/nix/store/d83azynzk08d6ya7kzl9b1vpd83q0fwb-verilator-3.920/share/verilator\" -Wno-char-subscripts -Wno-unused -c ../V3ParseGrammar.cpp
building of '/nix/store/1xl2w809cf9big4hs2asnvf6ly97015z-verilator-3.920.drv' timed out after 3600 seconds
[31;1merror:[0m build of '/nix/store/1xl2w809cf9big4hs2asnvf6ly97015z-verilator-3.920.drv' failed
```
