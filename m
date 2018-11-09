From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocamlbuild: 0.12.0 -> 0.13.1
Date: Fri, 09 Nov 2018 16:42:12 +0000
Message-ID: <50025.c437418751@nixpkgs.nixlore.dev>
In-Reply-To: <50025@nixpkgs.nixlore.dev>
References: <50025@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50025#issuecomment-437418751
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Failure on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50025&attempt_id=6f8a1565-552d-4c4b-b0f0-6a33be8f56c4)

Attempted: ocamlPackages.wasm

Partial log (click to expand)
```
ocamlbuild -cflags '-w +a-4-27-42-44-45 -warn-error +a' -I util -I syntax -I binary -I text -I valid -I runtime -I exec -I script -I host -I main -libs bigarray -quiet wasm.cmx
+ /nix/store/hwf2kgm1ad03dibzxc7ym5dvfjysvp7h-ocaml-4.06.1/bin/ocamlc.opt -pack bigarray.cma -bin-annot util/lib.cmo binary/utf8.cmo exec/float.cmo exec/f32.cmo exec/f64.cmo exec/numeric_error.cmo exec/int.cmo exec/i32.cmo exec/i64.cmo syntax/types.cmo syntax/values.cmo runtime/memory.cmo util/source.cmo syntax/ast.cmo util/error.cmo binary/encode.cmo exec/i64_convert.cmo syntax/operators.cmo binary/decode.cmo script/script.cmo text/parser.cmo text/lexer.cmo text/parse.cmo util/sexpr.cmo text/arrange.cmo exec/i32_convert.cmo exec/f32_convert.cmo exec/f64_convert.cmo exec/eval_numeric.cmo runtime/func.cmo runtime/global.cmo runtime/table.cmo runtime/instance.cmo exec/eval.cmo host/env.cmo main/flags.cmo script/import.cmo script/js.cmo text/print.cmo valid/valid.cmo script/run.cmo host/spectest.cmo -o wasm.cmo
File "_none_", line 1:
Error: /nix/store/hwf2kgm1ad03dibzxc7ym5dvfjysvp7h-ocaml-4.06.1/lib/ocaml/bigarray.cma is not a bytecode object file
Command exited with code 2.
make: *** [Makefile:83: _build/wasm.cmx] Error 10
rm wasm.mlpack _tags
make: Leaving directory '/build/source/interpreter'
builder for '/nix/store/0s8g6pghahck74lk8skp1fx03wlnjj22-ocaml4.06.1-wasm-1.0.drv' failed with exit code 2
error: build of '/nix/store/0s8g6pghahck74lk8skp1fx03wlnjj22-ocaml4.06.1-wasm-1.0.drv' failed
```
