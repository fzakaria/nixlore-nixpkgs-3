From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opa: update
Date: Tue, 25 Oct 2016 18:08:33 +0000
Message-ID: <19806.c256114087@nixpkgs.nixlore.dev>
In-Reply-To: <19806@nixpkgs.nixlore.dev>
References: <19806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19806#issuecomment-256114087
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It gets a lot further now but it still does not build:

```
/nix/store/w1f0labnmxmkdaljs4v2rsbvh43r3264-ocaml-4.02.3/bin/ocamlc.opt -c -g -warn-error A -w L -w Z -I ocamllib/libbase -I compiler/buildinfos -I compiler/compilerlib -I compiler/libqmlcompil -I compiler/libtrx -I compiler/opacapi -I compiler/passlib -I compiler/opalang -I compiler/opalang/classic_syntax -I compiler/opalang/js_syntax -I tools -I ocamllib -I lib -I compiler -I tools/build -o compiler/opalang/classic_syntax/opa_classic_parser.cmo compiler/opalang/classic_syntax/opa_classic_parser.ml
/nix/store/w1f0labnmxmkdaljs4v2rsbvh43r3264-ocaml-4.02.3/bin/ocamlc.opt -c -g -warn-error A -w L -w Z -I ocamllib/libbase -I compiler/buildinfos -I compiler/compilerlib -I compiler/libqmlcompil -I compiler/libtrx -I compiler/opacapi -I compiler/passlib -I compiler/opalang -I compiler/opalang/classic_syntax -I compiler/opalang/js_syntax -I tools -I ocamllib -I lib -I compiler -I tools/build -o compiler/opalang/classic_syntax/parser_utils.cmo compiler/opalang/classic_syntax/parser_utils.ml
/nix/store/w1f0labnmxmkdaljs4v2rsbvh43r3264-ocaml-4.02.3/bin/ocamlc.opt -c -g -warn-error A -w L -w Z -I ocamllib/libbase -I compiler/buildinfos -I compiler/compilerlib -I compiler/libqmlcompil -I compiler/libtrx -I compiler/opacapi -I compiler/passlib -I compiler/opalang -I compiler/opalang/classic_syntax -I compiler/opalang/js_syntax -I tools -I ocamllib -I lib -I compiler -I tools/build -o compiler/opalang/js_syntax/opa_js_parser.cmo compiler/opalang/js_syntax/opa_js_parser.ml
/nix/store/w1f0labnmxmkdaljs4v2rsbvh43r3264-ocaml-4.02.3/bin/ocamlc.opt -c -g -warn-error A -w L -w Z -I ocamllib/libbase -I compiler/compilerlib -I compiler/libqmlcompil -I compiler/opacapi -I compiler/passlib -pp 'perl /tmp/nix-build-opa-4310.drv-0/opalang-a13d45af30bc955c40c4b320353fb21e4ecacbc5-src/tools/utils/ppdebug.pl' -I compiler/opalang -I compiler/opalang/classic_syntax -I compiler/opalang/js_syntax -I tools -I ocamllib -I lib -I compiler -I tools/build -o compiler/opalang/opaMapToIdent.cmo compiler/opalang/opaMapToIdent.ml
+ /nix/store/w1f0labnmxmkdaljs4v2rsbvh43r3264-ocaml-4.02.3/bin/ocamlc.opt -c -g -warn-error A -w L -w Z -I ocamllib/libbase -I compiler/compilerlib -I compiler/libqmlcompil -I compiler/passlib -I compiler/opalang -I compiler/opalang/classic_syntax -I compiler/opalang/js_syntax -I tools -I ocamllib -I lib -I compiler -I tools/build -o compiler/opalang/opaPrint.cmo compiler/opalang/opaPrint.ml
Command got signal -10.
make: *** [Makefile:44: node] Error 11
builder for ‘/nix/store/wvi9i9m9jmq2qakvjmd3pij6s2viw3mq-opa-4310.drv’ failed with exit code 2
error: build of ‘/nix/store/wvi9i9m9jmq2qakvjmd3pij6s2viw3mq-opa-4310.drv’ failed
exit 100
```
