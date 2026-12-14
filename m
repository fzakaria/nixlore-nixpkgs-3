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
Message-ID: <20261214004417.kHo9CihR52tLp0q-eIAMARnJlV1GytiBxr-Pz6PAANE@z>

Add OxCaml package scope that compiles with OxCaml compiler from #602105, similar to existing `ocamlPackages` scope. The new scope also includes the latest pre-release version of Jane Street libraries (v0.18): 219 packages, covering everything in the nixpkgs v0.17 set that has a v0.18 pre-release.

The OxCaml package scope intentionally omits `recurseIntoAttrs` because v0.18 hasn't been released yet, and because only 833 of the 1,244 packages that evaluate in the scope build with the OxCaml compiler. We should keep it like that at least until v0.18 is released, and I can confirm that ~most packages in the new scope build.

Because the new top-level attribute lacks `recurseIntoAttrs`, I ran `nixpkgs-review` by manually supplying the Jane Street set and all packages this PR overrides with `-p` flags.

Generated with Opus 5.5 and 5.6, with my guidance and code review. I gave the least amount of scrutiny to `update.py`, the script that generates pinned files. It worked nicely in this case, and I felt like it would be useful to have for next version bump so I checked it in.

## Packages that do not build with 0.18 yet

- `lsp`, `linol`, `linol-lwt`: not compatible with `ppx_yojson_conv_lib` v0.18
- `ppx_cold`, `ppx_python`, `virtual_dom_toplayer`: not in the v0.18 pre-release

`codicons` and `gel` are not in the v0.18 pre-release either, but their v0.17 versions build.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review rev dc87657eb9d6232a5f1939bb8b1a4d9dee458943 --package oxcamlPackages.abstract_algebra --package oxcamlPackages.accessor [...]`
Commit: `dc87657eb9d6232a5f1939bb8b1a4d9dee458943`

---
### `x86_64-linux`

  ✅ 255 packages built:

- oxcamlPackages.abstract_algebra
- oxcamlPackages.accessor_base
- oxcamlPackages.accessor_core
- oxcamlPackages.alcotest
- oxcamlPackages.am_running_how_js
- oxcamlPackages.am_running_test
- oxcamlPackages.angstrom
- oxcamlPackages.async
- oxcamlPackages.async_durable
- oxcamlPackages.async_extra
- oxcamlPackages.async_find
- oxcamlPackages.async_inotify
- oxcamlPackages.async_interactive
- oxcamlPackages.accessor
- oxcamlPackages.async_kernel
- oxcamlPackages.async_log
- oxcamlPackages.accessor_async
- oxcamlPackages.async_rpc_kernel
- oxcamlPackages.async_sendfile
- oxcamlPackages.async_shell
- oxcamlPackages.async_smtp
- oxcamlPackages.async_ssl
- oxcamlPackages.async_unix
- oxcamlPackages.async_websocket
- oxcamlPackages.babel
- oxcamlPackages.base
- oxcamlPackages.base64
- oxcamlPackages.base_bigstring
- oxcamlPackages.base_internalhash_types
- oxcamlPackages.base_quickcheck
- oxcamlPackages.base_stubs
- oxcamlPackages.base_trie
- oxcamlPackages.basement
- oxcamlPackages.bidirectional_map
- oxcamlPackages.bignum
- oxcamlPackages.bigstringaf
- oxcamlPackages.bin_prot
- oxcamlPackages.async_rpc_websocket
- oxcamlPackages.bonsai
- oxcamlPackages.bonsai_concrete
- oxcamlPackages.async_js
- oxcamlPackages.browser
- oxcamlPackages.capitalization
- oxcamlPackages.capsule
- oxcamlPackages.capsule0
- oxcamlPackages.cohttp_5_3
- oxcamlPackages.cohttp_async_websocket
- oxcamlPackages.cohttp_static_handler
- oxcamlPackages.command_nodejs
- oxcamlPackages.content_security_policy
- oxcamlPackages.core
- oxcamlPackages.core_bench
- oxcamlPackages.core_extended
- oxcamlPackages.core_kernel
- oxcamlPackages.core_unix
- oxcamlPackages.css_values
- oxcamlPackages.csvfields
- oxcamlPackages.ctypes
- oxcamlPackages.ctypes-foreign
- oxcamlPackages.dedent
- oxcamlPackages.delimited_parsing
- oxcamlPackages.digestif
- oxcamlPackages.ecaml
- oxcamlPackages.email_message
- oxcamlPackages.env_config
- oxcamlPackages.expect_test_helpers_async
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
- oxcamlPackages.fuzzy_match
- oxcamlPackages.fzf
- oxcamlPackages.gen_js_api
- oxcamlPackages.hex_encode
- oxcamlPackages.higher_kinded
- oxcamlPackages.incr_dom
- oxcamlPackages.incr_map
- oxcamlPackages.incr_select
- oxcamlPackages.incremental
- oxcamlPackages.indentation_buffer
- oxcamlPackages.int_repr
- oxcamlPackages.jane-street-headers
- oxcamlPackages.jane_rope
- oxcamlPackages.janestreet_cpuid
- oxcamlPackages.js_of_ocaml
- oxcamlPackages.js_of_ocaml-compiler
- oxcamlPackages.js_of_ocaml-lwt
- oxcamlPackages.js_of_ocaml-ppx
- oxcamlPackages.js_of_ocaml-ppx_deriving_json
- oxcamlPackages.js_of_ocaml-runtime
- oxcamlPackages.js_of_ocaml-toplevel
- oxcamlPackages.js_of_ocaml-tyxml
- oxcamlPackages.js_of_ocaml_patches
- oxcamlPackages.jsonaf
- oxcamlPackages.jst-config
- oxcamlPackages.legacy_diffable
- oxcamlPackages.lru_cache
- oxcamlPackages.lwt
- oxcamlPackages.man_in_the_middle_debugger
- oxcamlPackages.memtrace
- oxcamlPackages.n_ary
- oxcamlPackages.nonempty_list_type
- oxcamlPackages.notty-community
- oxcamlPackages.notty_async
- oxcamlPackages.numeric_string
- oxcamlPackages.ocaml-compiler-libs
- oxcamlPackages.ocaml-embed-file
- oxcamlPackages.ocaml_intrinsics
- oxcamlPackages.ocaml_intrinsics_kernel
- oxcamlPackages.ocaml_openapi_generator
- oxcamlPackages.ocamlbuild
- oxcamlPackages.of_json
- oxcamlPackages.ojs
- oxcamlPackages.ordinal_abbreviation
- oxcamlPackages.parsexp
- oxcamlPackages.parsexp_prefix
- oxcamlPackages.parsexp_symbolic_automaton
- oxcamlPackages.patdiff
- oxcamlPackages.patience_diff
- oxcamlPackages.pending_or_error
- oxcamlPackages.pipe_with_writer_error
- oxcamlPackages.polling_state_rpc
- oxcamlPackages.portable
- oxcamlPackages.portable_intrusive_stack
- oxcamlPackages.portable_lockfree_htbl
- oxcamlPackages.posixat
- oxcamlPackages.ppx_accessor
- oxcamlPackages.ppx_array_base
- oxcamlPackages.ppx_assert
- oxcamlPackages.ppx_base
- oxcamlPackages.ppx_bench
- oxcamlPackages.ppx_bin_prot
- oxcamlPackages.ppx_box
- oxcamlPackages.ppx_builtin
- oxcamlPackages.ppx_compare
- oxcamlPackages.ppx_conv_func
- oxcamlPackages.ppx_css
- oxcamlPackages.ppx_csv_conv
- oxcamlPackages.ppx_custom_printf
- oxcamlPackages.ppx_debug_assert
- oxcamlPackages.ppx_demo
- oxcamlPackages.ppx_derive_at_runtime
- oxcamlPackages.ppx_deriving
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
- oxcamlPackages.ppx_quick_test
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
- oxcamlPackages.ppx_yojson_conv
- oxcamlPackages.ppx_yojson_conv_lib
- oxcamlPackages.ppxlib
- oxcamlPackages.ppxlib_ast
- oxcamlPackages.ppxlib_jane
- oxcamlPackages.profunctor
- oxcamlPackages.protocol_version_header
- oxcamlPackages.qcheck-core
- oxcamlPackages.re
- oxcamlPackages.re2
- oxcamlPackages.record_builder
- oxcamlPackages.redis-async
- oxcamlPackages.regex_parser_intf
- oxcamlPackages.resource_cache
- oxcamlPackages.roundtrippable_command_param
- oxcamlPackages.sedlex
- oxcamlPackages.semantic_version
- oxcamlPackages.sexp
- oxcamlPackages.sexp_diff
- oxcamlPackages.sexp_grammar
- oxcamlPackages.sexp_macro
- oxcamlPackages.sexp_pretty
- oxcamlPackages.sexp_select
- oxcamlPackages.sexp_type
- oxcamlPackages.sexplib
- oxcamlPackages.sexplib0
- oxcamlPackages.shell
- oxcamlPackages.shexp
- oxcamlPackages.small_numbers_shim
- oxcamlPackages.spawn
- oxcamlPackages.splay_tree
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
- oxcamlPackages.timezone
- oxcamlPackages.topkg
- oxcamlPackages.toplayer
- oxcamlPackages.topological_sort
- oxcamlPackages.typerep
- oxcamlPackages.unboxed
- oxcamlPackages.unboxed_datatypes
- oxcamlPackages.unique
- oxcamlPackages.univ_map
- oxcamlPackages.uopt
- oxcamlPackages.username
- oxcamlPackages.username_kernel
- oxcamlPackages.uutf
- oxcamlPackages.variantslib
- oxcamlPackages.vcaml
- oxcamlPackages.versioned_polling_state_rpc
- oxcamlPackages.virtual_dom
- oxcamlPackages.wasm_of_ocaml-compiler
- oxcamlPackages.yojson
- oxcamlPackages.zarith
- oxcamlPackages.zarith_stubs_js
- oxcamlPackages.zstandard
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
base-commit: 01e48b64bf646583fa0dce322ba22aa6be966032
