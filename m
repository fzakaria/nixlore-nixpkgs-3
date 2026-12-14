From: =?utf-8?q?Dimitrije_Radojevi=C4=87?= <me@dimitrije.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] ocamlPackages_oxcaml: init
Date: Mon, 14 Dec 2026 00:44:18 +0000
Message-ID: <602140.patch.a47c784b90ee@nixpkgs.nixlore.dev>
In-Reply-To: <602140@nixpkgs.nixlore.dev>
References: <602140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602140/commits/a47c784b90ee43caea3fd67d057eb32fe9609e3e
X-GitHub-Login: dimitrijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adds oxcamlPackages, an OCaml package scope built against OxCaml. All
OxCaml-specific changes live in one overrideScope (oxcaml/overrides.nix),
so the existing ocamlPackages_* sets are unaffected.

The scope is wrapped with `dontRecurseIntoAttrs`, since many OCaml packages do
not build with OxCaml yet. See the README for what is supported.

Assisted-by: Claude Code (Claude Opus 5.5, Claude Opus 5.6)
---
 .../ocaml-modules/oxcaml/README.md            |  24 ++
 .../ocaml-modules/oxcaml/opam-repository.nix  |  16 +
 .../ocaml-modules/oxcaml/overrides.nix        | 106 ++++++
 .../ocaml-modules/oxcaml/patch-sets.nix       | 350 ++++++++++++++++++
 pkgs/top-level/all-packages.nix               |   3 +
 pkgs/top-level/ocaml-packages.nix             |   6 +
 6 files changed, 505 insertions(+)
 create mode 100644 pkgs/development/ocaml-modules/oxcaml/README.md
 create mode 100644 pkgs/development/ocaml-modules/oxcaml/opam-repository.nix
 create mode 100644 pkgs/development/ocaml-modules/oxcaml/overrides.nix
 create mode 100644 pkgs/development/ocaml-modules/oxcaml/patch-sets.nix

diff --git a/pkgs/development/ocaml-modules/oxcaml/README.md b/pkgs/development/ocaml-modules/oxcaml/README.md
new file mode 100644
index 000000000000..260370905a92
--- /dev/null
+++ b/pkgs/development/ocaml-modules/oxcaml/README.md
@@ -0,0 +1,24 @@
+# OxCaml package scope
+
+`oxcamlPackages` is a `mkOcamlPackages` scope built against
+[OxCaml](https://oxcaml.org). OxCaml's mode system and extended Parsetree break
+a number of libraries, so only these packages are known to build: every
+package defined in `./overrides.nix`, plus `dune_3`.
+
+The scope is not `recurseIntoAttrs`, so these packages are not in the binary
+cache. `merlin` does not build: OxCaml needs its own.
+
+## Patches
+
+The OxCaml compatibility patches come from
+[oxcaml/opam-repository](https://github.com/oxcaml/opam-repository), pinned in
+`./opam-repository.nix`, and are applied exactly as its recipes list them
+(`./patch-sets.nix`). Each recipe used is the newest that accepts the packaged
+`oxcaml`.
+
+## Adding a package
+
+Prefer `prev.<pkg>.overrideAttrs` with the oxopam patches (`withPatches`) over
+redefining it. Propagate every library its dune files name: dune records the
+full library closure, so a missing one fails downstream as
+`Library "X" not found`.
diff --git a/pkgs/development/ocaml-modules/oxcaml/opam-repository.nix b/pkgs/development/ocaml-modules/oxcaml/opam-repository.nix
new file mode 100644
index 000000000000..44cbf7213205
--- /dev/null
+++ b/pkgs/development/ocaml-modules/oxcaml/opam-repository.nix
@@ -0,0 +1,16 @@
+# The OxCaml compatibility patches live in oxcaml/opam-repository; they are
+# referenced by path rather than vendored.
+{ fetchFromGitHub }:
+
+let
+  src = fetchFromGitHub {
+    owner = "oxcaml";
+    repo = "opam-repository";
+    rev = "5ff118a6d20fc726ca45ec51f8b2d72428c096dd";
+    hash = "sha256-r3HA9NswAxEwEylQvdIDz5foEoWAVqieu57zbHoD19Q=";
+  };
+in
+{
+  inherit src;
+  patchesFor = { dir, patches }: map (name: "${src}/packages/${dir}/files/${name}") patches;
+}
diff --git a/pkgs/development/ocaml-modules/oxcaml/overrides.nix b/pkgs/development/ocaml-modules/oxcaml/overrides.nix
new file mode 100644
index 000000000000..12406f9da119
--- /dev/null
+++ b/pkgs/development/ocaml-modules/oxcaml/overrides.nix
@@ -0,0 +1,106 @@
+# OxCaml-specific changes to the OCaml package scope. See ./README.md.
+{ fetchFromGitHub }:
+
+final: prev:
+
+let
+  oxOpam = import ./opam-repository.nix { inherit fetchFromGitHub; };
+  inherit (oxOpam) patchesFor;
+  patchSets = import ./patch-sets.nix;
+
+  withPatches =
+    pkg: set:
+    pkg.overrideAttrs (old: {
+      patches = (old.patches or [ ]) ++ patchesFor set;
+    });
+
+  # Fetches one directory under external/ in the OxCaml repository. Non-cone
+  # mode leaves out the top-level files, which dune would take as the project.
+  oxcamlSubtree =
+    {
+      rev,
+      dir,
+      hash,
+    }:
+    fetchFromGitHub {
+      owner = "oxcaml";
+      repo = "oxcaml";
+      inherit rev hash;
+      sparseCheckout = [ "/${dir}/" ];
+      nonConeMode = true;
+    };
+in
+
+{
+  re = final.buildDunePackage {
+    pname = "re";
+    version = "1.14.0+ox1";
+    src = fetchFromGitHub {
+      owner = "ocaml";
+      repo = "ocaml-re";
+      rev = "cb63cdf6d355d7eff97c88c0cf90dd567a0faf06";
+      hash = "sha256-xE2ZDEvXXxgNTzFNmh+fEGgz/xir8bnPfF+CnuAgibQ=";
+    };
+    patches = patchesFor patchSets.re;
+    doCheck = false; # requires ounit2, not in the dune -p closure
+    propagatedBuildInputs = [ final.seq ];
+  };
+
+  # OxCaml keeps its own ocaml-compiler-libs, matching its compiler-libs.
+  ocaml-compiler-libs = prev.ocaml-compiler-libs.overrideAttrs (
+    old:
+    let
+      src = oxcamlSubtree {
+        rev = "9ef2add23e96c4bac737844a8f087c8e622ec2dc";
+        dir = "external/ocaml-compiler-libs";
+        hash = "sha256-aixODIN3qJTtv7vvSHSq1Itbi1OvRZ5cLZoQ5Xt1n2s=";
+      };
+    in
+    {
+      version = "0.17.0+ox1";
+      inherit src;
+      sourceRoot = "${src.name}/external/ocaml-compiler-libs";
+      patches = patchesFor patchSets.ocaml_compiler_libs;
+    }
+  );
+
+  uutf = withPatches prev.uutf patchSets.uutf;
+  zarith = withPatches prev.zarith patchSets.zarith;
+  findlib = withPatches prev.findlib patchSets.findlib;
+  ocamlbuild = withPatches prev.ocamlbuild patchSets.ocamlbuild;
+  topkg = withPatches prev.topkg patchSets.topkg;
+
+  # js_of_ocaml-compiler requires yojson < 3.0.0.
+  yojson = withPatches (prev.yojson.overrideAttrs {
+    version = "2.2.2";
+    __intentionallyOverridingVersion = true;
+  }) patchSets.yojson;
+
+  # The patch does not apply to 6.1.3 and later, which reformatted the sources.
+  # The libev stubs do not build against OxCaml's headers.
+  lwt = withPatches (
+    (prev.lwt.override {
+      libev = null;
+      version = "6.1.2";
+    }).overrideAttrs
+      {
+        src = fetchFromGitHub {
+          owner = "ocsigen";
+          repo = "lwt";
+          tag = "6.1.2";
+          hash = "sha256-9Uxo1ekB3VcvdR4FCVdVWzvPHuVwflYIdD/fWvg0/kc=";
+        };
+      }
+  ) patchSets.lwt;
+
+  bigstringaf = withPatches prev.bigstringaf patchSets.bigstringaf;
+  faraday = withPatches prev.faraday patchSets.faraday;
+
+  # The group-domains test needs an OxCaml built with multidomain.
+  alcotest = prev.alcotest.overrideAttrs {
+    doCheck = final.ocaml.multidomain or false;
+  };
+
+  # The tests partially apply functions, which local_ mode rejects.
+  qcheck-core = prev.qcheck-core.overrideAttrs { doCheck = false; };
+}
diff --git a/pkgs/development/ocaml-modules/oxcaml/patch-sets.nix b/pkgs/development/ocaml-modules/oxcaml/patch-sets.nix
new file mode 100644
index 000000000000..6fe5cb354ac9
--- /dev/null
+++ b/pkgs/development/ocaml-modules/oxcaml/patch-sets.nix
@@ -0,0 +1,350 @@
+# oxcaml/opam-repository patches, one entry per recipe, generated from its opam files.
+{
+  ppxlib_ast = {
+    dir = "ppxlib_ast/ppxlib_ast.0.39.0+ox";
+    patches = [
+      "dune.patch"
+      "location_check.ml.patch"
+      "ppxlib+ast+ast.ml.patch"
+      "ppxlib+ast+ast_helper_lite.ml.patch"
+      "ppxlib+ast+ast_helper_lite.mli.patch"
+      "ppxlib+ast+location_error.ml.patch"
+      "ppxlib+ast+location_error.mli.patch"
+      "ppxlib+ast+supported_version+supported_version.ml.patch"
+      "ppxlib+ast+versions.ml.patch"
+      "ppxlib+ast+versions.mli.patch"
+      "ppxlib+astlib+ast_414.ml.patch"
+      "ppxlib+astlib+ast_500.ml.patch"
+      "ppxlib+astlib+ast_999.ml.patch"
+      "ppxlib+astlib+ast_metadata.mli.patch"
+      "ppxlib+astlib+astlib.ml.patch"
+      "ppxlib+astlib+cinaps+astlib_cinaps_helpers.ml.patch"
+      "ppxlib+astlib+config+gen.ml.patch"
+      "ppxlib+astlib+keyword.ml.patch"
+      "ppxlib+astlib+keyword.mli.patch"
+      "ppxlib+astlib+location.ml.patch"
+      "ppxlib+astlib+longident.ml.patch"
+      "ppxlib+astlib+longident.mli.patch"
+      "ppxlib+astlib+longident_504.ml.patch"
+      "ppxlib+astlib+longident_504.mli.patch"
+      "ppxlib+astlib+migrate_500_999.ml.patch"
+      "ppxlib+astlib+migrate_999_500.ml.patch"
+      "ppxlib+astlib+parse.mli.patch"
+      "ppxlib+astlib+pprintast.ml.patch"
+      "ppxlib+astlib+pprintast.mli.patch"
+      "ppxlib+astlib+stdlib0.ml.patch"
+      "ppxlib+doc+writing-ppxs.mld.patch"
+      "ppxlib+metaquot+ppxlib_metaquot.ml.patch"
+      "ppxlib+runner_as_ppx+ppxlib_runner_as_ppx.ml.patch"
+      "ppxlib+src+ast_builder.ml.patch"
+      "ppxlib+src+ast_builder.mli.patch"
+      "ppxlib+src+ast_builder_intf.ml.patch"
+      "ppxlib+src+ast_pattern.ml.patch"
+      "ppxlib+src+ast_pattern.mli.patch"
+      "ppxlib+src+ast_traverse.ml.patch"
+      "ppxlib+src+attribute.ml.patch"
+      "ppxlib+src+attribute.mli.patch"
+      "ppxlib+src+cinaps+ppxlib_cinaps_helpers.ml.patch"
+      "ppxlib+src+code_matcher.ml.patch"
+      "ppxlib+src+code_matcher.mli.patch"
+      "ppxlib+src+common.ml.patch"
+      "ppxlib+src+common.mli.patch"
+      "ppxlib+src+context_free.ml.patch"
+      "ppxlib+src+context_free.mli.patch"
+      "ppxlib+src+deriving.ml.patch"
+      "ppxlib+src+deriving.mli.patch"
+      "ppxlib+src+driver.ml.patch"
+      "ppxlib+src+driver.mli.patch"
+      "ppxlib+src+extension.ml.patch"
+      "ppxlib+src+gen+gen_ast_builder.ml.patch"
+      "ppxlib+src+gen+gen_ast_pattern.ml.patch"
+      "ppxlib+src+gen+import.ml.patch"
+      "ppxlib+src+ignore_unused_warning.ml.patch"
+      "ppxlib+src+location.ml.patch"
+      "ppxlib+src+location.mli.patch"
+      "ppxlib+src+longident.ml.patch"
+      "ppxlib+src+longident.mli.patch"
+      "ppxlib+src+name.ml.patch"
+      "ppxlib+src+ppxlib.ml.patch"
+      "ppxlib+src+utils.mli.patch"
+      "ppxlib+stdppx+stdppx.ml.patch"
+      "ppxlib+traverse+ppxlib_traverse.ml.patch"
+      "utils.ml.patch"
+    ];
+  };
+  ppxlib = {
+    dir = "ppxlib/ppxlib.0.39.0+ox";
+    patches = [
+      "dune.patch"
+      "location_check.ml.patch"
+      "ppxlib+ast+ast.ml.patch"
+      "ppxlib+ast+ast_helper_lite.ml.patch"
+      "ppxlib+ast+ast_helper_lite.mli.patch"
+      "ppxlib+ast+location_error.ml.patch"
+      "ppxlib+ast+location_error.mli.patch"
+      "ppxlib+ast+supported_version+supported_version.ml.patch"
+      "ppxlib+ast+versions.ml.patch"
+      "ppxlib+ast+versions.mli.patch"
+      "ppxlib+astlib+ast_414.ml.patch"
+      "ppxlib+astlib+ast_500.ml.patch"
+      "ppxlib+astlib+ast_999.ml.patch"
+      "ppxlib+astlib+ast_metadata.mli.patch"
+      "ppxlib+astlib+astlib.ml.patch"
+      "ppxlib+astlib+cinaps+astlib_cinaps_helpers.ml.patch"
+      "ppxlib+astlib+config+gen.ml.patch"
+      "ppxlib+astlib+keyword.ml.patch"
+      "ppxlib+astlib+keyword.mli.patch"
+      "ppxlib+astlib+location.ml.patch"
+      "ppxlib+astlib+longident.ml.patch"
+      "ppxlib+astlib+longident.mli.patch"
+      "ppxlib+astlib+longident_504.ml.patch"
+      "ppxlib+astlib+longident_504.mli.patch"
+      "ppxlib+astlib+migrate_500_999.ml.patch"
+      "ppxlib+astlib+migrate_999_500.ml.patch"
+      "ppxlib+astlib+parse.mli.patch"
+      "ppxlib+astlib+pprintast.ml.patch"
+      "ppxlib+astlib+pprintast.mli.patch"
+      "ppxlib+astlib+stdlib0.ml.patch"
+      "ppxlib+doc+writing-ppxs.mld.patch"
+      "ppxlib+metaquot+ppxlib_metaquot.ml.patch"
+      "ppxlib+runner_as_ppx+ppxlib_runner_as_ppx.ml.patch"
+      "ppxlib+src+ast_builder.ml.patch"
+      "ppxlib+src+ast_builder.mli.patch"
+      "ppxlib+src+ast_builder_intf.ml.patch"
+      "ppxlib+src+ast_pattern.ml.patch"
+      "ppxlib+src+ast_pattern.mli.patch"
+      "ppxlib+src+ast_traverse.ml.patch"
+      "ppxlib+src+attribute.ml.patch"
+      "ppxlib+src+attribute.mli.patch"
+      "ppxlib+src+cinaps+ppxlib_cinaps_helpers.ml.patch"
+      "ppxlib+src+code_matcher.ml.patch"
+      "ppxlib+src+code_matcher.mli.patch"
+      "ppxlib+src+common.ml.patch"
+      "ppxlib+src+common.mli.patch"
+      "ppxlib+src+context_free.ml.patch"
+      "ppxlib+src+context_free.mli.patch"
+      "ppxlib+src+deriving.ml.patch"
+      "ppxlib+src+deriving.mli.patch"
+      "ppxlib+src+driver.ml.patch"
+      "ppxlib+src+driver.mli.patch"
+      "ppxlib+src+extension.ml.patch"
+      "ppxlib+src+gen+gen_ast_builder.ml.patch"
+      "ppxlib+src+gen+gen_ast_pattern.ml.patch"
+      "ppxlib+src+gen+import.ml.patch"
+      "ppxlib+src+ignore_unused_warning.ml.patch"
+      "ppxlib+src+location.ml.patch"
+      "ppxlib+src+location.mli.patch"
+      "ppxlib+src+longident.ml.patch"
+      "ppxlib+src+longident.mli.patch"
+      "ppxlib+src+name.ml.patch"
+      "ppxlib+src+ppxlib.ml.patch"
+      "ppxlib+src+utils.mli.patch"
+      "ppxlib+stdppx+stdppx.ml.patch"
+      "ppxlib+traverse+ppxlib_traverse.ml.patch"
+      "utils.ml.patch"
+    ];
+  };
+  re = {
+    dir = "re/re.1.14.0+ox1";
+    patches = [
+      "re+lib+ast.ml.patch"
+      "re+lib+ast.mli.patch"
+      "re+lib+automata.ml.patch"
+      "re+lib+automata.mli.patch"
+      "re+lib+bit_vector.mli.patch"
+      "re+lib+category.mli.patch"
+      "re+lib+color_map.mli.patch"
+      "re+lib+compile.ml.patch"
+      "re+lib+compile.mli.patch"
+      "re+lib+core.mli.patch"
+      "re+lib+cset.ml.patch"
+      "re+lib+cset.mli.patch"
+      "re+lib+dense_map.ml.patch"
+      "re+lib+dense_map.mli.patch"
+      "re+lib+emacs.mli.patch"
+      "re+lib+fmt.mli.patch"
+      "re+lib+glob.mli.patch"
+      "re+lib+group.mli.patch"
+      "re+lib+hash_set.ml.patch"
+      "re+lib+hash_set.mli.patch"
+      "re+lib+iarray.ml.patch"
+      "re+lib+import.ml.patch"
+      "re+lib+mark_infos.ml.patch"
+      "re+lib+mark_infos.mli.patch"
+      "re+lib+parse_buffer.mli.patch"
+      "re+lib+pcre.ml.patch"
+      "re+lib+pcre.mli.patch"
+      "re+lib+perl.mli.patch"
+      "re+lib+pmark.ml.patch"
+      "re+lib+pmark.mli.patch"
+      "re+lib+posix.mli.patch"
+      "re+lib+posix_class.mli.patch"
+      "re+lib+re.ml.patch"
+      "re+lib+replace.mli.patch"
+      "re+lib+slice.mli.patch"
+      "re+lib+view.mli.patch"
+      "re+lib_test+expect+re_tests.ml.patch"
+      "re+lib_test+expect+test_partial.ml.patch"
+      "re+lib_test+expect+test_pcre.ml.patch"
+      "re+lib_test+expect+test_pcre_split.ml.patch"
+      "re+lib_test+expect+test_re.ml.patch"
+      "re+lib_test+re_private.ml.patch"
+    ];
+  };
+  js_of_ocaml_compiler = {
+    dir = "js_of_ocaml-compiler/js_of_ocaml-compiler.6.4.1+ox";
+    patches = [
+      "runtime-compat.patch"
+    ];
+  };
+  gen_js_api = {
+    dir = "gen_js_api/gen_js_api.1.1.7+ox";
+    patches = [
+      "gen-js-api+ppx-driver+gen_js_api_ppx_driver.ml.patch"
+      "gen-js-api+ppx-lib+gen_js_api_ppx.ml.patch"
+      "gen-js-api+unsafe_multidomain_alert.patch"
+      "gen-js-api-ast.patch"
+      "dune.patch"
+    ];
+  };
+  ojs = {
+    dir = "ojs/ojs.1.1.7+ox";
+    patches = [
+      "gen-js-api+ppx-driver+gen_js_api_ppx_driver.ml.patch"
+      "gen-js-api+ppx-lib+gen_js_api_ppx.ml.patch"
+      "gen-js-api+unsafe_multidomain_alert.patch"
+      "gen-js-api-ast.patch"
+      "dune.patch"
+    ];
+  };
+  sedlex = {
+    dir = "sedlex/sedlex.3.7+ox";
+    patches = [
+      "sedlex+syntax+ppx_sedlex.ml.patch"
+    ];
+  };
+  notty_community = {
+    dir = "notty-community/notty-community.0.2.4+ox3";
+    patches = [
+      "notty-disable_unsafe_multidomain.patch"
+      "notty-use_correct_newline_escape_code_and_stop_clearing_the_last_text_element_of_a_line.patch"
+      "notty-different_kinds_of_cursors.patch"
+      "notty-use_newline_instead_of_cursor_nextline_for_emacs_support.patch"
+      "notty-expose_fast_tty_width.patch"
+      "notty-do_not_send_clear_eol_on_full_lines.patch"
+      "notty-ctrl_backspace.patch"
+      "notty-reset-cursor-on-release.patch"
+      "notty-line_based_diffing_and_patching.patch"
+      "notty-defensively-ignore-corrupted-x10-vscode-mouse-codes.patch"
+      "notty-portabilize_notty_unix.patch"
+      "notty-add_href_support.patch"
+      "notty-default_color.patch"
+      "notty-set_save_and_restore_title.patch"
+      "notty-synchronized_output.patch"
+      "notty-expose-Text.graphemes.patch"
+      "notty-vs16_makes_characters_look_like_emojis.patch"
+      "notty-expose_operation_intermediate_representation.patch"
+      "notty-dynamic_mouse_reporting.patch"
+      "notty-hover_events.patch"
+      "notty-tail_recursive_concatm.patch"
+      "dune.patch"
+      "lwt.patch"
+    ];
+  };
+  uutf = {
+    dir = "uutf/uutf.1.0.4+ox";
+    patches = [
+      "uutf-locals.patch"
+      "uutf-portable.patch"
+    ];
+  };
+  zarith = {
+    dir = "zarith/zarith.1.14+ox1";
+    patches = [
+      "zarith+src+q.ml.patch"
+      "zarith+src+q.mli.patch"
+      "zarith+src+z.ml.patch"
+      "zarith+src+z.mli.patch"
+    ];
+  };
+  findlib = {
+    dir = "ocamlfind/ocamlfind.1.9.8+ox";
+    patches = [
+      "oxcaml-ocamlfind.patch"
+    ];
+  };
+  ocamlbuild = {
+    dir = "ocamlbuild/ocamlbuild.0.16.1+ox";
+    patches = [
+      "flambda2.patch"
+    ];
+  };
+  ocaml_compiler_libs = {
+    dir = "ocaml-compiler-libs/ocaml-compiler-libs.v0.17.0+ox1";
+    patches = [
+      "version.patch"
+    ];
+  };
+  yojson = {
+    dir = "yojson/yojson.2.2.2+ox";
+    patches = [
+      "oxcaml-yojson.patch"
+    ];
+  };
+  lwt = {
+    dir = "lwt/lwt.6.0.0+ox";
+    patches = [
+      "oxcaml.patch"
+    ];
+  };
+  topkg = {
+    dir = "topkg/topkg.1.1.1+ox";
+    patches = [
+      "topkg_string.patch"
+    ];
+  };
+  spawn = {
+    dir = "spawn/spawn.v0.17.0+ox";
+    patches = [
+      "spawn+src+spawn.ml.patch"
+      "spawn+src+spawn.mli.patch"
+    ];
+  };
+  angstrom = {
+    dir = "angstrom/angstrom.0.16.1+ox1";
+    patches = [
+      "angstrom.patch"
+      "angstrom-portability.patch"
+      "angstrom-local-args.patch"
+      "dune.patch"
+      "test.patch"
+    ];
+  };
+  bigstringaf = {
+    dir = "bigstringaf/bigstringaf.0.10.0+ox";
+    patches = [
+      "bigstringaf.patch"
+      "test.patch"
+    ];
+  };
+  faraday = {
+    dir = "faraday/faraday.0.8.2+ox1";
+    patches = [
+      "faraday-0.patch"
+      "faraday-1.patch"
+      "faraday-2.patch"
+    ];
+  };
+  basement = {
+    dir = "basement/basement.v0.18~preview.133.03+642";
+    patches = [
+      "fix-macos-include-order.patch"
+    ];
+  };
+  incremental = {
+    dir = "incremental/incremental.v0.18~preview.133.03+642";
+    patches = [
+      "macos.patch"
+    ];
+  };
+}
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 34aa145d8d68..0cd65a7f4a89 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -3562,6 +3562,9 @@ with pkgs;
   ocamlPackages = recurseIntoAttrs ocaml-ng.ocamlPackages;
   ocamlPackages_latest = recurseIntoAttrs ocaml-ng.ocamlPackages_latest;
 
+  # Not recurseIntoAttrs: most of this scope does not build against OxCaml.
+  oxcamlPackages = lib.dontRecurseIntoAttrs ocaml-ng.ocamlPackages_oxcaml;
+
   ocaml-crunch = ocamlPackages.crunch;
 
   inherit (ocaml-ng.ocamlPackages_4_14)
diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
index 47080e2e811f..e91c7c13e37e 100644
--- a/pkgs/top-level/ocaml-packages.nix
+++ b/pkgs/top-level/ocaml-packages.nix
@@ -2496,6 +2496,12 @@ rec {
       unsafeStringSupport = true;
     }
   );
+
+  ocamlPackages_oxcaml = (mkOcamlPackages pkgs.oxcaml).overrideScope (
+    import ../development/ocaml-modules/oxcaml/overrides.nix {
+      inherit (pkgs) fetchFromGitHub;
+    }
+  );
 }
 // lib.optionalAttrs config.allowAliases {
   ocamlPackages_4_00_1 = throw "ocamlPackages_4_00_1 has been removed. Please use a newer version of OCaml.";
