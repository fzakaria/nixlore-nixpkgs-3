From: "JeffLabonte" <JeffLabonte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] beluga: 20180403 -> unstable-2020-03-11
Date: Tue, 07 Apr 2020 02:46:39 +0000
Message-ID: <84535.r388747825@nixpkgs.nixlore.dev>
In-Reply-To: <84535@nixpkgs.nixlore.dev>
References: <84535@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84535#pullrequestreview-388747825
X-GitHub-Login: JeffLabonte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Beluge builds but there is a package that doesn't: 

```bash
$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/jflabonte/.cache/nixpkgs-review/pr-84535-1/build.nix
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
builder for '/nix/store/vibsabsv18yqm7wm0jlgmjcjf7r4k0k4-ocaml4.07.1-iri-0.4.0.drv' failed with exit code 2; last 10 log lines:
  building
  build flags: SHELL=/nix/store/ffli6m23501dkiznwlkf6n4xvrj02snr-bash-4.4-p23/bin/bash
  ocamlfind ocamlc -c -package sedlex,uutf,uunf.string -annot -bin-annot -safe-string -g iri_types.mli
  ocamlfind ocamlc -c -package sedlex,uutf,uunf.string -annot -bin-annot -safe-string -g iri_lexer.mli
  ocamlfind ocamlc -c -package sedlex,uutf,uunf.string -annot -bin-annot -safe-string -g iri.mli
  ocamlfind ocamlc -c -package sedlex,uutf,uunf.string -annot -bin-annot -safe-string -g iri_types.ml
  ocamlfind ocamlc -c -package sedlex,uutf,uunf.string -annot -bin-annot -safe-string -g iri_lexer.ml
  File "iri_lexer.ml", line 28, characters 14-27:
  Error: Uninterpreted extension 'sedlex.regexp'.
  make: *** [Makefile:69: iri_lexer.cmo] Error 2
cannot build derivation '/nix/store/ih4lpbqkkj7lnycj97h429mgh3dfhs78-ocaml4.07.1-xtmpl-0.17.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/x4113ahjknniq7pnwmhkzv08pp3hkwb2-higlo-0.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/aqal70g25991a94x573385bxhlyx1ddq-stog-0.18.0.drv': 2 dependencies couldn't be built
[1/0/2 built (1 failed)] building ocaml4.07.1-beluga-unstable-20200311 (checkPh[1/0/2 built (1 failed)] building ocaml4.07.1-beluga-unstable-20200311 (fixupPhcannot build derivation '/nix/store/qq2qrql10v195krcxazwl3wzrf12pa29-env.drv': 1 dependencies couldn't be built
[1 built (1 failed)]
error: build of '/nix/store/qq2qrql10v195krcxazwl3wzrf12pa29-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/84535
1 package failed to build:
stog

1 package built:
beluga
```
