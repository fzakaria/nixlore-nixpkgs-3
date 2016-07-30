From: "obadz" <obadz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [unison] use ocaml 4.02
Date: Sat, 30 Jul 2016 00:30:44 +0000
Message-ID: <17352.c236325529@nixpkgs.nixlore.dev>
In-Reply-To: <17352@nixpkgs.nixlore.dev>
References: <17352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17352#issuecomment-236325529
X-GitHub-Login: obadz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix-build -A unison` gets me this error:

```
ocamlopt -I /nix/store/fkpsdcx386rl0wd5z2vqdpfwy3nxzw1j-lablgtk-2.18.3/lib/ocaml/4.01.0/site-lib/lablgtk2 -g -I lwt -I ubase -I system -I fsmonitor -I fsmonitor/linux -I fsmonitor/windows -I system/generic -I lwt/generic -I +lablgtk2 -c /tmp/nix-build-unison-2.48.4.drv-0/src/uigtk2.mli
ocamlopt -I /nix/store/fkpsdcx386rl0wd5z2vqdpfwy3nxzw1j-lablgtk-2.18.3/lib/ocaml/4.01.0/site-lib/lablgtk2: uigtk2.ml ---> uigtk2.cmx
ocamlopt -I /nix/store/fkpsdcx386rl0wd5z2vqdpfwy3nxzw1j-lablgtk-2.18.3/lib/ocaml/4.01.0/site-lib/lablgtk2 -g -I lwt -I ubase -I system -I fsmonitor -I fsmonitor/linux -I fsmonitor/windows -I system/generic -I lwt/generic -I +lablgtk2 -c /tmp/nix-build-unison-2.48.4.drv-0/src/uigtk2.ml
File "/tmp/nix-build-unison-2.48.4.drv-0/src/uigtk2.ml", line 1:
Error: /nix/store/fkpsdcx386rl0wd5z2vqdpfwy3nxzw1j-lablgtk-2.18.3/lib/ocaml/4.01.0/site-lib/lablgtk2/pango.cmi
is not a compiled interface for this version of OCaml.
It seems to be for an older version of OCaml.
make: *** [Makefile.OCaml:435: uigtk2.cmx] Error 2
```
