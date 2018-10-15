From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] mlton: refactor and adds mlton20180207Binary mlton20180207 mltonHEAD
Date: Mon, 15 Oct 2018 16:50:46 +0000
Message-ID: <44386.c429929831@nixpkgs.nixlore.dev>
In-Reply-To: <44386@nixpkgs.nixlore.dev>
References: <44386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44386#issuecomment-429929831
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sure. It was a personal project: https://github.com/srdqty/sexpr-pp

Seems that you cannot redefine the `=` operator in the new version. I'm not sure which case is correct according to the SML definition. This project wasn't really idiomatic code, so maybe it doesn't affect many projects.

```
λx. make
mlton src/sexpr-repl.mlb
Error: src/symbol-table/symbol.sig 8.5-8.5.
  Special identifier cannot be specified by val: =.
    in: val = : ((t * t) -> bool)
Error: src/symbol-table/symbol-table.fun 39.10-39.10.
  Special identifier cannot be redefined by fun: =.
    in: fun op = (a, b) = (eq (a, b))
Error: src/symbol-table/symbol.sig 8.5-8.5.
  Special identifier cannot be specified by val: =.
    in: val = : ((t * t) -> bool)
Error: src/lexical-context/mark/mark.sig 7.7-7.7.
  Special identifier cannot be specified by val: =.
    in: val = : ((t * t) -> bool)
Error: src/lexical-context/mark/mark.sig 7.7-7.7.
  Special identifier cannot be specified by val: =.
    in: val = : ((t * t) -> bool)
Error: src/lexical-context/mark/mark.fun 17.10-17.10.
  Special identifier cannot be redefined by fun: =.
    in: fun op = (m1, m2) = (eq (m1, m2))
Error: src/symbol-table/symbol.sig 8.5-8.5.
  Special identifier cannot be specified by val: =.
    in: val = : ((t * t) -> bool)
unhandled exception: Fail: compilation aborted: parseAndElaborate reported errors
make: *** [Makefile:5: sexpr-repl] Error 1
```
