From: "xavierzwirtz" <xavierzwirtz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] esy: init at 0.6.2 WIP
Date: Tue, 21 Jul 2020 01:14:56 +0000
Message-ID: <85835.c661523892@nixpkgs.nixlore.dev>
In-Reply-To: <85835@nixpkgs.nixlore.dev>
References: <85835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85835#issuecomment-661523892
X-GitHub-Login: xavierzwirtz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried [setting this up in an fhs user env](https://github.com/xavierzwirtz/nixpkgs/tree/esy), looks like it got esy-ocaml compiling. Its getting farther along, but failing due to dune's build trying to call out to ocaml. Feels like something is preventing the built esy-ocaml from getting put on the path.

```
info esy 0.6.6 (using package.json)
info building @opam/ocamlbuild@opam:0.14.0@6ac75d03
info building @opam/jbuilder@opam:1.0+beta20.2@053ddcf2
info building @opam/ocamlfind@opam:1.8.1@ff07b0f9
info building @opam/dune@opam:2.1.3@8a848ab8
error: build failed with exit code: 1
  build log:
    # esy-build-package: building: @opam/dune@opam:2.1.3
    # esy-build-package: pwd: /home/xavier/.esy/3/b/opam__s__dune-opam__c__2.1.3-50f7540b
    # esy-build-package: running: 'ocaml' 'bootstrap.ml' '-j' '4'
    esy-build-package: unable to resolve command: ocaml

  building @opam/dune@opam:2.1.3
esy: exiting due to errors above
```
