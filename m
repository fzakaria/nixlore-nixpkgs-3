From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Coq package questions
Date: Tue, 24 Jan 2017 21:15:40 +0000
Message-ID: <14829.c274940986@nixpkgs.nixlore.dev>
In-Reply-To: <14829@nixpkgs.nixlore.dev>
References: <14829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14829#issuecomment-274940986
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note also that my discussions with Enrico revealed that it might be a Nix issue.  Here's my dialog with him:

> I'm trying to package this release for Nix, but I'm getting an error quite error in the build process when using Coq 8.6:

```
> CAMLC -pp -c ssreflect.ml4
> findlib: [WARNING] cannot read directory /dev/null: Not a directory
> Redundant [TYPED AS] clause in [ARGUMENT EXTEND ssrindex].
> File "ssreflect.ml4", line 670, characters 21-26:
> Error: Unbound module Gramext
> Did you mean Gram?
```

He writes:

```
Hard to say.  Could be no .cmi file from Coq compilation installed, or
camlp5 missing/not in path.  Try calling
  make H=
or 
  make -f Makefile.coq VERBOSE=1
so that the commands are printed verbosely
```

> I confirm that camlp5 is on the path: Camlp5 version 6.17 (ocaml 4.01.0)

```
Here I've used OPAM to intall Coq 8.6 and its deps:

gares@gargamel:~$ find opam-coq.8.6.0/ -name gramext\*
opam-coq.8.6.0/system/lib/camlp5/gramext.cmi
opam-coq.8.6.0/system/lib/camlp5/gramext.mli
opam-coq.8.6.0/system/lib/camlp5/gramext.cmx

where opam-coq.8.6.0/ is the opam root.
```

> Interesting, I have these two files, but not the .mli:

```
/nix/store/8640hpgpfqsw2xzn5w2qsipiz7211f38-camlp5_transitional-6.17/lib/ocaml/4.01.0/site-lib/camlp5/gramext.cmi
/nix/store/8640hpgpfqsw2xzn5w2qsipiz7211f38-camlp5_transitional-6.17/lib/ocaml/4.01.0/site-lib/camlp5/gramext.cmx
```

> Is it the missing .mli that's the problem, or the location of these files, do you think?

```
compilation must find the cm* via -I flags.
```
