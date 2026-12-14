From: "dimitrijer" <dimitrijer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] ocamlPackages_oxcaml: init with Jane Street packages at 0.18 prerelease
Date: Mon, 14 Dec 2026 00:44:17 +0000
Message-ID: <602140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602140
X-GitHub-Login: dimitrijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214004417.NQo7ybyIR_ETxX2Ywsv9jjX48sLCIYRd6kX2djMAeCw@z>

Add OxCaml package scope that compiles with OxCaml compiler from #602105, similar to existing `ocamlPackages` scope. The new scope also includes the latest pre-release version of Jane Street libraries (v0.18).

The OxCaml package scope intentionally omits `recurseIntoAttrs` because I only confirmed ~170 packages build with the OxCaml compiler, and because v0.18 hasn't been released yet. We should keep it like that at least until v0.18 is released, and I can confirm that ~most packages in the new scope build.

Because the new top-level attribute lacks `recurseIntoAttrs`, I ran `nixpkgs-review` by manually supplying all libraries that I know build with `-p` flags.

Generated with Opus 5.5 and 5.6, with my guidance and code review. I gave the least amount of scrutiny to `update.py`, the script that generates pinned files. It worked nicely in this case, and I felt like it would be useful to have for next version bump so I checked it in.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 602140 --package oxcamlPackages.ppx_diff --package oxcamlPackages.topkg --package oxcamlPackages.ppx_log --package oxcamlPackages.ppx_custom_printf --package oxcamlPackages.ppx_int63_literal --package oxcamlPackages.re --package oxcamlPackages.small_numbers_shim --package oxcamlPackages.ppx_template --package oxcamlPackages.legacy_diffable --package oxcamlPackages.ojs --package oxcamlPackages.incr_map --package oxcamlPackages.ppx_jsonaf_conv --package oxcamlPackages.filesystem --package oxcamlPackages.ppx_fuelproof --package oxcamlPackages.ocaml-compiler-libs --package oxcamlPackages.variantslib --package oxcamlPackages.ppx_base --package oxcamlPackages.am_running_test --package oxcamlPackages.ppx_string_conv --package oxcamlPackages.basement --package oxcamlPackages.zarith_stubs_js --package oxcamlPackages.incr_select --package oxcamlPackages.incremental --package oxcamlPackages.angstrom --package oxcamlPackages.pipe_with_writer_error --package oxcamlPackages.async_js --package oxcamlPackages.qcheck-ounit --package oxcamlPackages.jane-street-headers --package oxcamlPackages.ppx_enumerate --package oxcamlPackages.js_of_ocaml-ppx --package oxcamlPackages.am_running_how_js --package oxcamlPackages.file_path --package oxcamlPackages.spawn --package oxcamlPackages.zarith --package oxcamlPackages.ppx_compare --package oxcamlPackages.capsule0 --package oxcamlPackages.ppx_sexp_value --package oxcamlPackages.ppx_box --package oxcamlPackages.textutils_kernel --package oxcamlPackages.core_extended --package oxcamlPackages.incr_dom --package oxcamlPackages.ppx_hash --package oxcamlPackages.abstract_algebra --package oxcamlPackages.portable_intrusive_stack --package oxcamlPackages.pending_or_error --package oxcamlPackages.unboxed_datatypes --package oxcamlPackages.async_kernel --package oxcamlPackages.js_of_ocaml-runtime --package oxcamlPackages.bonsai_concrete --package oxcamlPackages.ppx_typerep_conv --package oxcamlPackages.qcheck --package oxcamlPackages.ppxlib --package oxcamlPackages.float_array --package oxcamlPackages.js_of_ocaml --package oxcamlPackages.jst-config --package oxcamlPackages.sexplib --package oxcamlPackages.ppx_builtin --package oxcamlPackages.bonsai --package oxcamlPackages.js_of_ocaml-compiler --package oxcamlPackages.ppx_inline_test --package oxcamlPackages.ppx_string --package oxcamlPackages.bonsai_web --package oxcamlPackages.core_kernel --package oxcamlPackages.ocaml_intrinsics_kernel --package oxcamlPackages.sedlex --package oxcamlPackages.of_json --package oxcamlPackages.protocol_version_header --package oxcamlPackages.uopt --package oxcamlPackages.base_bigstring --package oxcamlPackages.bigstringaf --package oxcamlPackages.splittable_random --package oxcamlPackages.fieldslib --package oxcamlPackages.typerep --package oxcamlPackages.ppx_stable_witness --package oxcamlPackages.ppxlib_jane --package oxcamlPackages.ppx_var_name --package oxcamlPackages.ocaml-embed-file --package oxcamlPackages.qcheck-core --package oxcamlPackages.ppx_assert --package oxcamlPackages.css_values --package oxcamlPackages.bignum --package oxcamlPackages.parsexp --package oxcamlPackages.browser --package oxcamlPackages.ppx_pipebang --package oxcamlPackages.univ_map --package oxcamlPackages.streamable --package oxcamlPackages.ppx_globalize --package oxcamlPackages.ppx_optcomp --package oxcamlPackages.ppx_debug_assert --package oxcamlPackages.core --package oxcamlPackages.versioned_polling_state_rpc --package oxcamlPackages.ppx_fixed_literal --package oxcamlPackages.ppx_shorthand --package oxcamlPackages.async_rpc_kernel --package oxcamlPackages.ppx_js_style --package oxcamlPackages.string_dict --package oxcamlPackages.unboxed --package oxcamlPackages.faraday --package oxcamlPackages.async_unix --package oxcamlPackages.ppx_sexp_conv --package oxcamlPackages.expect_test_helpers_core --package oxcamlPackages.babel --package oxcamlPackages.flexible_sexp --package oxcamlPackages.base --package oxcamlPackages.record_builder --package oxcamlPackages.portable --package oxcamlPackages.gen_js_api --package oxcamlPackages.ppx_jane --package oxcamlPackages.ppx_stable --package oxcamlPackages.ppx_embed_file --package oxcamlPackages.ppx_pattern_bind --package oxcamlPackages.expect_test_helpers_base --package oxcamlPackages.stdio --package oxcamlPackages.lwt --package oxcamlPackages.stored_reversed --package oxcamlPackages.ppx_helpers --package oxcamlPackages.ppx_typed_fields --package oxcamlPackages.unique --package oxcamlPackages.notty_async --package oxcamlPackages.notty-community --package oxcamlPackages.ppx_variants_conv --package oxcamlPackages.ppx_ignore_instrumentation --package oxcamlPackages.ppx_bench --package oxcamlPackages.ppx_bin_prot --package oxcamlPackages.bin_prot --package oxcamlPackages.ppxlib_ast --package oxcamlPackages.ppx_module_timer --package oxcamlPackages.base_internalhash_types --package oxcamlPackages.textutils --package oxcamlPackages.tilde_f --package oxcamlPackages.sexp_type --package oxcamlPackages.alcotest --package oxcamlPackages.ppx_tydi --package oxcamlPackages.ppx_optional --package oxcamlPackages.time_now --package oxcamlPackages.ppx_sexp_message --package oxcamlPackages.nonempty_list_type --package oxcamlPackages.virtual_dom --package oxcamlPackages.yojson --package oxcamlPackages.base_quickcheck --package oxcamlPackages.ppx_disable_unused_warnings --package oxcamlPackages.findlib --package oxcamlPackages.jsonaf --package oxcamlPackages.capsule --package oxcamlPackages.portable_lockfree_htbl --package oxcamlPackages.ppx_css --package oxcamlPackages.core_unix --package oxcamlPackages.async_log --package oxcamlPackages.bonsai_term --package oxcamlPackages.sexp_pretty --package oxcamlPackages.ppx_let --package oxcamlPackages.int_repr --package oxcamlPackages.ppx_expect --package oxcamlPackages.testable_timeout --package oxcamlPackages.uutf --package oxcamlPackages.ppx_portable --package oxcamlPackages.async --package oxcamlPackages.capitalization --package oxcamlPackages.fastdom --package oxcamlPackages.janestreet_lru_cache --package oxcamlPackages.ocamlbuild --package oxcamlPackages.toplayer --package oxcamlPackages.ppx_fields_conv --package oxcamlPackages.async_durable --package oxcamlPackages.polling_state_rpc --package oxcamlPackages.base_stubs --package oxcamlPackages.ocaml_intrinsics --package oxcamlPackages.sexplib0 --package oxcamlPackages.ppx_array_base --package oxcamlPackages.ppx_here`
Commit: `0a69f2abd96a8f2349337ae12a410d3bc2af1a68`

---
### `x86_64-linux`

  ✅ 170 packages built:

- oxcamlPackages.abstract_algebra
- oxcamlPackages.am_running_test
- oxcamlPackages.angstrom
- oxcamlPackages.alcotest
- oxcamlPackages.async
- oxcamlPackages.async_durable
- oxcamlPackages.async_kernel
- oxcamlPackages.async_log
- oxcamlPackages.async_rpc_kernel
- oxcamlPackages.async_unix
- oxcamlPackages.babel
- oxcamlPackages.base
- oxcamlPackages.base_bigstring
- oxcamlPackages.am_running_how_js
- oxcamlPackages.base_internalhash_types
- oxcamlPackages.base_stubs
- oxcamlPackages.base_quickcheck
- oxcamlPackages.basement
- oxcamlPackages.bigstringaf
- oxcamlPackages.bin_prot
- oxcamlPackages.bignum
- oxcamlPackages.bonsai
- oxcamlPackages.bonsai_concrete
- oxcamlPackages.async_js
- oxcamlPackages.browser
- oxcamlPackages.capitalization
- oxcamlPackages.capsule
- oxcamlPackages.capsule0
- oxcamlPackages.core
- oxcamlPackages.core_extended
- oxcamlPackages.core_kernel
- oxcamlPackages.core_unix
- oxcamlPackages.css_values
- oxcamlPackages.expect_test_helpers_base
- oxcamlPackages.expect_test_helpers_core
- oxcamlPackages.faraday
- oxcamlPackages.fastdom
- oxcamlPackages.fieldslib
- oxcamlPackages.file_path
- oxcamlPackages.filesystem
- oxcamlPackages.findlib
- oxcamlPackages.flexible_sexp
- oxcamlPackages.float_array
- oxcamlPackages.gen_js_api
- oxcamlPackages.incr_dom
- oxcamlPackages.incr_map
- oxcamlPackages.incr_select
- oxcamlPackages.incremental
- oxcamlPackages.int_repr
- oxcamlPackages.jane-street-headers
- oxcamlPackages.janestreet_lru_cache
- oxcamlPackages.js_of_ocaml
- oxcamlPackages.js_of_ocaml-compiler
- oxcamlPackages.js_of_ocaml-ppx
- oxcamlPackages.js_of_ocaml-runtime
- oxcamlPackages.jsonaf
- oxcamlPackages.jst-config
- oxcamlPackages.legacy_diffable
- oxcamlPackages.lwt
- oxcamlPackages.nonempty_list_type
- oxcamlPackages.notty-community
- oxcamlPackages.notty_async
- oxcamlPackages.ocaml-compiler-libs
- oxcamlPackages.ocaml-embed-file
- oxcamlPackages.ocaml_intrinsics
- oxcamlPackages.ocaml_intrinsics_kernel
- oxcamlPackages.ocamlbuild
- oxcamlPackages.of_json
- oxcamlPackages.ojs
- oxcamlPackages.parsexp
- oxcamlPackages.pending_or_error
- oxcamlPackages.pipe_with_writer_error
- oxcamlPackages.polling_state_rpc
- oxcamlPackages.portable
- oxcamlPackages.portable_intrusive_stack
- oxcamlPackages.portable_lockfree_htbl
- oxcamlPackages.ppx_array_base
- oxcamlPackages.ppx_assert
- oxcamlPackages.ppx_base
- oxcamlPackages.ppx_bench
- oxcamlPackages.ppx_bin_prot
- oxcamlPackages.ppx_box
- oxcamlPackages.ppx_builtin
- oxcamlPackages.ppx_compare
- oxcamlPackages.ppx_css
- oxcamlPackages.ppx_custom_printf
- oxcamlPackages.ppx_debug_assert
- oxcamlPackages.ppx_diff
- oxcamlPackages.ppx_disable_unused_warnings
- oxcamlPackages.ppx_embed_file
- oxcamlPackages.ppx_enumerate
- oxcamlPackages.ppx_expect
- oxcamlPackages.ppx_fields_conv
- oxcamlPackages.ppx_fixed_literal
- oxcamlPackages.ppx_fuelproof
- oxcamlPackages.ppx_globalize
- oxcamlPackages.ppx_hash
- oxcamlPackages.ppx_helpers
- oxcamlPackages.ppx_here
- oxcamlPackages.ppx_ignore_instrumentation
- oxcamlPackages.ppx_inline_test
- oxcamlPackages.ppx_int63_literal
- oxcamlPackages.ppx_jane
- oxcamlPackages.ppx_js_style
- oxcamlPackages.ppx_jsonaf_conv
- oxcamlPackages.ppx_let
- oxcamlPackages.ppx_log
- oxcamlPackages.ppx_module_timer
- oxcamlPackages.ppx_optcomp
- oxcamlPackages.ppx_optional
- oxcamlPackages.ppx_pattern_bind
- oxcamlPackages.ppx_pipebang
- oxcamlPackages.ppx_portable
- oxcamlPackages.ppx_sexp_conv
- oxcamlPackages.ppx_sexp_message
- oxcamlPackages.ppx_sexp_value
- oxcamlPackages.ppx_shorthand
- oxcamlPackages.ppx_stable
- oxcamlPackages.ppx_stable_witness
- oxcamlPackages.ppx_string
- oxcamlPackages.ppx_string_conv
- oxcamlPackages.ppx_template
- oxcamlPackages.ppx_tydi
- oxcamlPackages.ppx_typed_fields
- oxcamlPackages.ppx_typerep_conv
- oxcamlPackages.ppx_var_name
- oxcamlPackages.ppx_variants_conv
- oxcamlPackages.ppxlib
- oxcamlPackages.ppxlib_ast
- oxcamlPackages.ppxlib_jane
- oxcamlPackages.protocol_version_header
- oxcamlPackages.qcheck
- oxcamlPackages.qcheck-core
- oxcamlPackages.qcheck-ounit
- oxcamlPackages.re
- oxcamlPackages.record_builder
- oxcamlPackages.sedlex
- oxcamlPackages.sexp_pretty
- oxcamlPackages.sexp_type
- oxcamlPackages.sexplib
- oxcamlPackages.sexplib0
- oxcamlPackages.small_numbers_shim
- oxcamlPackages.spawn
- oxcamlPackages.splittable_random
- oxcamlPackages.stdio
- oxcamlPackages.stored_reversed
- oxcamlPackages.streamable
- oxcamlPackages.string_dict
- oxcamlPackages.testable_timeout
- oxcamlPackages.textutils
- oxcamlPackages.textutils_kernel
- oxcamlPackages.tilde_f
- oxcamlPackages.time_now
- oxcamlPackages.topkg
- oxcamlPackages.toplayer
- oxcamlPackages.typerep
- oxcamlPackages.unboxed
- oxcamlPackages.unboxed_datatypes
- oxcamlPackages.unique
- oxcamlPackages.univ_map
- oxcamlPackages.uopt
- oxcamlPackages.uutf
- oxcamlPackages.variantslib
- oxcamlPackages.versioned_polling_state_rpc
- oxcamlPackages.virtual_dom
- oxcamlPackages.yojson
- oxcamlPackages.zarith
- oxcamlPackages.zarith_stubs_js
- oxcamlPackages.bonsai_term
- oxcamlPackages.bonsai_web

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/602140
base-commit: 433df30abc8fac2398709c4174475d165a6e59ea
