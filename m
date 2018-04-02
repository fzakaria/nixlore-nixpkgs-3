From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ocaml_extlib: 1.7.2 -> 1.7.4
Date: Mon, 02 Apr 2018 12:21:54 +0000
Message-ID: <37836.c377918440@nixpkgs.nixlore.dev>
In-Reply-To: <37836@nixpkgs.nixlore.dev>
References: <37836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37836#issuecomment-377918440
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Here is the tail of the log I get on Darwin:

```
ocamlfind ocamlopt -pp "cppo -D OCAML4  -D OCAML4_02  -D OCAML4_03  -D OCAML4_04  -D OCAML4_05  -D OCAML4_06  -D WITH_BYTES" -g -bin-annot -package bytes -c extBuffer.mli extBuffer.ml
File "extBuffer.mli", line 1:
Error: Wrong file naming: uchar.cmi contains the compiled interface for
UChar when Uchar was expected
make[1]: *** [Makefile:52: extBuffer.cmx] Error 2
```
