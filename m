From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gringo fails to build in master
Date: Wed, 02 Nov 2016 08:14:57 +0000
Message-ID: <19950.c257798962@nixpkgs.nixlore.dev>
In-Reply-To: <19950@nixpkgs.nixlore.dev>
References: <19950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19950#issuecomment-257798962
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Personally, I'm not specifically interested in `gringo`. I would like to build OCaml packages which depend on `opam`. `opam`'s derivation depends on `aspcud` which in turns depends on `gringo`.
Here is an explanation from the OPAM team of the dependency on `aspcud`: http://opam.ocaml.org/doc/Install.html#ExternalSolvers. It could apparently be dropped completely or replaced with another solver such as `packup`.

`aspcud` is from the same team as `gringo` and `clingo`. From this page http://www.cs.uni-potsdam.de/wv/aspcud/ it seems that `aspcud` depends on `gringo` but `gringo` itself is now part of `clingo`, as shown on https://github.com/potassco/clingo:

> Clingo combines both gringo and clasp into a monolithic system.

Additionally, it looks like `aspcud` is the only package depending on `gringo` in nixpkgs: https://github.com/NixOS/nixpkgs/search?q=gringo
and `opam` is the only package depending on `aspcud`: https://github.com/NixOS/nixpkgs/search?q=aspcud

To me any solution would be fine (replacing `gringo` with `clingo` or replacing `aspcud` with something else or merely dropping this dependency). Maybe the OCaml team of nixpkgs should be consulted on this matter and `topic: ocaml` be added to this issue.
