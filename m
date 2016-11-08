From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocaml-cstruct: 1.6.0 -> 2.3.0
Date: Tue, 08 Nov 2016 20:04:34 +0000
Message-ID: <20172.c259244126@nixpkgs.nixlore.dev>
In-Reply-To: <20172@nixpkgs.nixlore.dev>
References: <20172@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20172#issuecomment-259244126
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vbgl no, I did some testing, it does not work.

This is the error with standard `ocamlPackages`:

```
configuring
ocamlfind: Package `ppx_tools.metaquot' not found
W: Field 'pkg_ppx_tools_metaquot' is not set: Command ''/nix/store/pxrr9pa01bazbcjy4kdf6kyvr8il70cd-ocaml-findlib-1.6.1/bin/ocamlfind' query -format %d ppx_tools.metaquot > '/tmp/nix-build-ocaml-cstruct-2.3.0.drv-0/oasis-5b264d.txt'' terminated with error code 2
E: Cannot find findlib package ppx_tools.metaquot
E: Failure("1 configuration error")
```

Even with `withPpx = false` this error does not occur in `ocamlPackages_4_02`.
