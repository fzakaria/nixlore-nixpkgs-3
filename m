From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dune_2: fix hash
Date: Sun, 23 Feb 2020 15:20:36 +0000
Message-ID: <80809.c590079418@nixpkgs.nixlore.dev>
In-Reply-To: <80809@nixpkgs.nixlore.dev>
References: <80809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80809#issuecomment-590079418
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upstream retagged 2.3.1 again, and now it does not build:
```
nix-build -A dune_2
these derivations will be built:
  /nix/store/bq120hpmmvai4xqf73xqf3pk4r9bchcn-dune-2.3.1.drv
building '/nix/store/bq120hpmmvai4xqf73xqf3pk4r9bchcn-dune-2.3.1.drv'...
⋮
./.duneboot.exe
Done: 53/647 (jobs: 8)cd _boot && /nix/store/vvhkf305m0ivsxrm645f7lx87x93f7z1-ocaml-4.07.1/bin/ocamlopt.opt -c -g -I +threads fcntl_stubs.c
clang-7: warning: argument unused during compilation: '-fno-strict-overflow' [-Wunused-command-line-argument]
Done: 449/647 (jobs: 8)cd _boot && /nix/store/vvhkf305m0ivsxrm645f7lx87x93f7z1-ocaml-4.07.1/bin/ocamlopt.opt -c -g -no-alias-deps -w -49 -pp ./pp/pp.exe -dump-ast -I +threads dune__module_name.ml
File "src/dune/module_name.ml", line 101, characters 10-23:
Error: Unbound value of_string_opt
make: *** [Makefile:30: dune.exe] Error 2
builder for '/nix/store/bq120hpmmvai4xqf73xqf3pk4r9bchcn-dune-2.3.1.drv' failed with exit code 2
error: build of '/nix/store/bq120hpmmvai4xqf73xqf3pk4r9bchcn-dune-2.3.1.drv' failed
```
