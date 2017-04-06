From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add BAP to nixpkgs
Date: Thu, 06 Apr 2017 09:01:45 +0000
Message-ID: <24586.c292112667@nixpkgs.nixlore.dev>
In-Reply-To: <24586@nixpkgs.nixlore.dev>
References: <24586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24586#issuecomment-292112667
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This does not build on darwin:
```
+ /nix/store/kvbnjil5xiscmsl0sxx27pcsy2d3q0rz-ocaml-findlib-1.7.1/bin/ocamlfind ocamlopt -linkpkg -g -I lib/bap_disasm -linkpkg -predicates used_config -predicates used_bundle -predicates used_bap_future -predicates used_plugins -predicates used_regular -predicates used_graphlib -predicates used_types -predicates used_bap_image -predicates used_disasm -predicates used_sema -predicates used_bap -predicates used_bap_byteweight -predicates ppx_driver -package zarith -package uuidm -package uri -package unix -package ppx_variants_conv -package ppx_jane -package ppx_here -package ppx_enumerate -package ocamlgraph -package findlib -package fileutils -package dynlink -package core_kernel -package cmdliner -package camlzip -package findlib.dynload -package re.posix -package curl lib/bap_bundle/bundle.cmxa lib/bap_config/config.cmxa lib/bap_future/bap_future.cmxa lib/regular/regular.cmxa lib/graphlib/graphlib.cmxa lib/bap_types/types.cmxa lib/bap_image/bap_image.cmxa lib/bap_disasm/disasm.cmxa lib/bap_plugins/plugins.cmxa lib/bap_sema/sema.cmxa lib/bap/bap.cmxa lib/bap_byteweight/bap_byteweight.cmxa src/bap_fmt_spec.cmx src/bap_source_type.cmx src/bap_options.cmx src/bap_cmdline_terms.cmx src/bap_plugin_loader.cmx src/symbols.cmx src/bap_byteweight_main.cmx -o src/bap_byteweight_main.native
ld: library not found for -lssh2
```

This does not build with OCaml 4.03 nor 4.04: `ocamlfind: Package ‘ppx_jane’ not found`.
