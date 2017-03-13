From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-llvm: 3.7.1 -> 3.9.1
Date: Mon, 13 Mar 2017 03:32:36 +0000
Message-ID: <23803.c286008062@nixpkgs.nixlore.dev>
In-Reply-To: <23803@nixpkgs.nixlore.dev>
References: <23803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23803#issuecomment-286008062
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have tested with success for the toy compiler for the Kaleidoscope language provided in the [LLVM tutorial](http://llvm.org/docs/tutorial/).

```
$ cd /tmp
$ wget http://releases.llvm.org/3.9.1/llvm-3.9.1.src.tar.xz
$ tar -Jxvf /var/tmp/llvm-3.9.1.src.tar.xz 
$ cd llvm-3.9.1.src/examples/OCaml-Kaleidoscope/Chapter3/
$ nix-shell --pure -p gcc llvm "(recurseIntoAttrs (callPackage /alt/nixpkgs/pkgs/top-level/ocaml-packages.nix {}).ocamlPackages_latest)."{ocaml,ocamlbuild,findlib,camlp4,llvm}
$ ocamlbuild toy.byte -use-ocamlfind -package llvm
$ ./toy.byte 
```
