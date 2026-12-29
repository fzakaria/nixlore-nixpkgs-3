From: "secretmango" <secretmango@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: uutils-findutils
Date: Tue, 29 Dec 2026 00:21:36 +0000
Message-ID: <608743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/608743
X-GitHub-Login: secretmango
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Unstable (27.05)

### Steps to reproduce

install uutils-findutils

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/357989217

### Relevant log output

```console
Using versionCheckHook
Running phase: unpackPhase
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking source archive /nix/store/8qkmq3sxzkv1s3cwnvk121w7b0cp2b2s-source
source root is source
Executing cargoSetupPostUnpackHook
Finished cargoSetupPostUnpackHook
Running phase: patchPhase
@nix { "action": "setPhase", "phase": "patchPhase" }
Executing cargoSetupPostPatchHook
Validating consistency between /build/source/Cargo.lock and /build/uutils-findutils-0.11.0-vendor/Cargo.lock
Finished cargoSetupPostPatchHook
Running phase: updateAutotoolsGnuConfigScriptsPhase
@nix { "action": "setPhase", "phase": "updateAutotoolsGnuConfigScriptsPhase" }
Running phase: configurePhase
@nix { "action": "setPhase", "phase": "configurePhase" }
Running phase: buildPhase
@nix { "action": "setPhase", "phase": "buildPhase" }
Executing cargoBuildHook
cargoBuildHook flags: -j 8 --target x86_64-unknown-linux-gnu --offline --profile release
[1m[33mwarning[0m[1m: `package.homepage` is redundant with `package.repository`[0m
 [1m[94m--> [0mCargo.toml:4:12
  [1m[94m|[0m
[1m[94m4[0m [1m[94m|[0m homepage = "https://github.com/uutils/findutils"
  [1m[94m|[0m            [1m[33m^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[0m
[1m[94m5[0m [1m[94m|[0m repository = "https://github.com/uutils/findutils"
  [1m[94m|[0m              [1m[94m-------------------------------------[0m
  [1m[94m|[0m
  [1m[94m= [0m[1mnote[0m: `cargo::redundant_homepage` is set to `warn` by default
[1m[96mhelp[0m: consider removing `package.homepage`
[1m[33mwarning[0m: `findutils` (manifest) generated 1 warning
[1m[92m   Compiling[0m proc-macro2 v1.0.107
[1m[92m   Compiling[0m unicode-ident v1.0.24
[1m[92m   Compiling[0m quote v1.0.47
[1m[92m   Compiling[0m bitflags v2.13.1
[1m[92m   Compiling[0m cfg_aliases v0.2.2
[1m[92m   Compiling[0m memchr v2.8.3
[1m[92m   Compiling[0m libc v0.2.189
[1m[92m   Compiling[0m thiserror v2.0.21
[1m[92m   Compiling[0m rustix v1.1.5
[1m[92m   Compiling[0m linux-raw-sys v0.12.1
[1m[92m   Compiling[0m autocfg v1.5.1
[1m[92m   Compiling[0m find-msvc-tools v0.1.9
[1m[92m   Compiling[0m utf8parse v0.2.2
[1m[92m   Compiling[0m rustc-hash v2.1.3
[1m[92m   Compiling[0m shlex v2.0.1
[1m[92m   Compiling[0m type-map v0.5.1
[1m[92m   Compiling[0m anstyle-parse v1.0.0
[1m[92m   Compiling[0m cc v1.4.0
[1m[92m   Compiling[0m is_terminal_polyfill v1.70.2
[1m[92m   Compiling[0m num-traits v0.2.19
[1m[92m   Compiling[0m anstyle v1.0.14
[1m[92m   Compiling[0m anstyle-query v1.1.5
[1m[92m   Compiling[0m pkg-config v0.3.33
[1m[92m   Compiling[0m cfg-if v1.0.4
[1m[92m   Compiling[0m colorchoice v1.0.5
[1m[92m   Compiling[0m anstream v1.0.0
[1m[92m   Compiling[0m nix v0.31.3
[1m[92m   Compiling[0m syn v3.0.3
[1m[92m   Compiling[0m nix v0.30.1
[1m[92m   Compiling[0m clap_lex v1.1.0
[1m[92m   Compiling[0m smallvec v1.15.2
[1m[92m   Compiling[0m strsim v0.11.1
[1m[92m   Compiling[0m unicode-width v0.2.2
[1m[92m   Compiling[0m self_cell v1.3.0
[1m[92m   Compiling[0m aho-corasick v1.1.5
[1m[92m   Compiling[0m jiff-core v0.1.0
[1m[92m   Compiling[0m onig_sys v69.9.3
[1m[92m   Compiling[0m regex-syntax v0.8.11
[1m[92m   Compiling[0m once_cell v1.21.4
[1m[92m   Compiling[0m yansi v1.0.1
[1m[92m   Compiling[0m uucore v0.12.0
[1m[92m   Compiling[0m ariadne v0.6.0
[1m[92m   Compiling[0m jiff v0.2.35
[1m[92m   Compiling[0m os_display v0.1.4
[1m[92m   Compiling[0m uucore_procs v0.12.0
[1m[92m   Compiling[0m bstr v1.13.0
[1m[92m   Compiling[0m terminal_size v0.4.4
[1m[92m   Compiling[0m clap_builder v4.6.7
[1m[92m   Compiling[0m displaydoc v0.2.7
[1m[92m   Compiling[0m thiserror-impl v2.0.21
[1m[92m   Compiling[0m regex-automata v0.4.16
[1m[92m   Compiling[0m tinystr v0.8.3
[1m[92m   Compiling[0m winnow v1.0.4
[1m[92m   Compiling[0m unic-langid-impl v0.9.6
[1m[92m   Compiling[0m unic-langid v0.9.6
[1m[92m   Compiling[0m intl-memoizer v0.5.3
[1m[92m   Compiling[0m fluent-langneg v0.13.1
[1m[92m   Compiling[0m intl_pluralrules v7.0.2
[1m[92m   Compiling[0m fluent-syntax v0.12.0
[1m[92m   Compiling[0m same-file v1.0.6
[1m[92m   Compiling[0m fluent-bundle v0.16.0
[1m[92m   Compiling[0m dunce v1.0.5
[1m[92m   Compiling[0m either v1.17.0
[1m[92m   Compiling[0m bitflags v1.3.2
[1m[92m   Compiling[0m iana-time-zone v0.1.65
[1m[92m   Compiling[0m faccess v0.2.4
[1m[92m   Compiling[0m fluent v0.17.0
[1m[92m   Compiling[0m chrono v0.4.45
[1m[92m   Compiling[0m itertools v0.15.0
[1m[92m   Compiling[0m parse_datetime v0.17.0
[1m[92m   Compiling[0m clap v4.6.7
[1m[92m   Compiling[0m walkdir v2.5.0
[1m[92m   Compiling[0m regex v1.13.1
[1m[92m   Compiling[0m argmax v0.4.0
[1m[92m   Compiling[0m onig v6.5.3
[1m[92m   Compiling[0m findutils v0.11.0 (/build/source)
[1m[92m    Finished[0m `release` profile [optimized] target(s) in 1m 50s
Executing cargoInstallPostBuildHook
Finished cargoInstallPostBuildHook
Finished cargoBuildHook
buildPhase completed in 1 minutes 52 seconds
Running phase: checkPhase
@nix { "action": "setPhase", "phase": "checkPhase" }
Executing cargoCheckHook
cargoCheckHook flags: -j 8 --profile release --target x86_64-unknown-linux-gnu --offline -- --skip=find::tests::test_find_newer_xy_before_changed_time --skip=find::matchers::printf::tests::test_printf_permissions --skip=find::matchers::printf::tests::test_printf_permissions_precision_and_flags --skip=find_ls_shows_file_type_and_special_bits --skip=exec_accepts_relative_path_entries
[1m[33mwarning[0m[1m: `package.homepage` is redundant with `package.repository`[0m
 [1m[94m--> [0mCargo.toml:4:12
  [1m[94m|[0m
[1m[94m4[0m [1m[94m|[0m homepage = "https://github.com/uutils/findutils"
  [1m[94m|[0m            [1m[33m^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^[0m
[1m[94m5[0m [1m[94m|[0m repository = "https://github.com/uutils/findutils"
  [1m[94m|[0m              [1m[94m-------------------------------------[0m
  [1m[94m|[0m
  [1m[94m= [0m[1mnote[0m: `cargo::redundant_homepage` is set to `warn` by default
[1m[96mhelp[0m: consider removing `package.homepage`
[1m[33mwarning[0m: `findutils` (manifest) generated 1 warning
[1m[92m   Compiling[0m libc v0.2.189
[1m[92m   Compiling[0m cfg-if v1.0.4
[1m[92m   Compiling[0m nix v0.31.3
[1m[92m   Compiling[0m bitflags v2.13.1
[1m[92m   Compiling[0m memchr v2.8.3
[1m[92m   Compiling[0m num-conv v0.2.2
[1m[92m   Compiling[0m time-core v0.1.9
[1m[92m   Compiling[0m uucore v0.12.0
[1m[92m   Compiling[0m linux-raw-sys v0.12.1
[1m[92m   Compiling[0m tinystr v0.8.3
[1m[92m   Compiling[0m anstyle v1.0.14
[1m[92m   Compiling[0m unic-langid-impl v0.9.6
[1m[92m   Compiling[0m time-macros v0.2.32
[1m[92m   Compiling[0m num-traits v0.2.19
[1m[92m   Compiling[0m aho-corasick v1.1.5
[1m[92m   Compiling[0m rustix v1.1.5
[1m[92m   Compiling[0m syn v2.0.119
[1m[92m   Compiling[0m serde_core v1.0.229
[1m[92m   Compiling[0m utf8parse v0.2.2
[1m[92m   Compiling[0m regex-syntax v0.8.11
[1m[92m   Compiling[0m anstyle-parse v1.0.0
[1m[92m   Compiling[0m unic-langid v0.9.6
[1m[92m   Compiling[0m is_terminal_polyfill v1.70.2
[1m[92m   Compiling[0m anstyle-query v1.1.5
[1m[92m   Compiling[0m colorchoice v1.0.5
[1m[92m   Compiling[0m crossbeam-utils v0.8.22
[1m[92m   Compiling[0m anstream v1.0.0
[1m[92m   Compiling[0m serde v1.0.229
[1m[92m   Compiling[0m zmij v1.0.23
[1m[92m   Compiling[0m zerocopy v0.8.55
[1m[92m   Compiling[0m rustc-hash v2.1.3
[1m[92m   Compiling[0m once_cell v1.21.4
[1m[92m   Compiling[0m clap_lex v1.1.0
[1m[92m   Compiling[0m strsim v0.11.1
[1m[92m   Compiling[0m either v1.17.0
[1m[92m   Compiling[0m crossbeam-epoch v0.9.20
[1m[92m   Compiling[0m type-map v0.5.1
[1m[92m   Compiling[0m thiserror v2.0.21
[1m[92m   Compiling[0m serde_derive v1.0.229
[1m[92m   Compiling[0m regex-automata v0.4.16
[1m[92m   Compiling[0m terminal_size v0.4.4
[1m[92m   Compiling[0m clap_builder v4.6.7
[1m[92m   Compiling[0m crossbeam-deque v0.8.7
[1m[92m   Compiling[0m serde_json v1.0.151
[1m[92m   Compiling[0m fluent-syntax v0.12.0
[1m[92m   Compiling[0m intl-memoizer v0.5.3
[1m[92m   Compiling[0m intl_pluralrules v7.0.2
[1m[92m   Compiling[0m fluent-langneg v0.13.1
[1m[92m   Compiling[0m smallvec v1.15.2
[1m[92m   Compiling[0m rand_core v0.10.1
[1m[92m   Compiling[0m itoa v1.0.18
[1m[92m   Compiling[0m winnow v1.0.4
[1m[92m   Compiling[0m zerocopy-derive v0.8.55
[1m[92m   Compiling[0m yansi v1.0.1
[1m[92m   Compiling[0m getrandom v0.4.3
[1m[92m   Compiling[0m rayon-core v1.13.0
[1m[92m   Compiling[0m clap v4.6.7
[1m[92m   Compiling[0m equivalent v1.0.2
[1m[92m   Compiling[0m anyhow v1.0.104
[1m[92m   Compiling[0m unicode-width v0.2.2
[1m[92m   Compiling[0m jiff-core v0.1.0
[1m[92m   Compiling[0m hashbrown v0.17.1
[1m[92m   Compiling[0m semver v1.0.28
[1m[92m   Compiling[0m self_cell v1.3.0
[1m[92m   Compiling[0m fluent-bundle v0.16.0
[1m[92m   Compiling[0m rustc_version v0.4.1
[1m[92m   Compiling[0m toml_parser v1.1.3+spec-1.1.0
[1m[92m   Compiling[0m indexmap v2.14.0
[1m[92m   Compiling[0m regex v1.13.1
[1m[92m   Compiling[0m bstr v1.13.0
[1m[92m   Compiling[0m socket2 v0.6.5
[1m[92m   Compiling[0m approx v0.5.1
[1m[92m   Compiling[0m jiff v0.2.35
[1m[92m   Compiling[0m codspeed v4.7.0
[1m[92m   Compiling[0m lazy_static v1.5.0
[1m[92m   Compiling[0m plotters-backend v0.3.7
[1m[92m   Compiling[0m same-file v1.0.6
[1m[92m   Compiling[0m toml_datetime v1.1.1+spec-1.1.0
[1m[92m   Compiling[0m deranged v0.5.8
[1m[92m   Compiling[0m num_threads v0.1.7
[1m[92m   Compiling[0m ciborium-io v0.2.2
[1m[92m   Compiling[0m powerfmt v0.2.0
[1m[92m   Compiling[0m toml_edit v0.25.13+spec-1.1.0
[1m[92m   Compiling[0m plotters-svg v0.3.7
[1m[92m   Compiling[0m walkdir v2.5.0
[1m[92m   Compiling[0m colored v2.2.0
[1m[92m   Compiling[0m time v0.3.55
[1m[92m   Compiling[0m dns-lookup v4.0.1
[1m[92m   Compiling[0m statrs v0.18.0
[1m[92m   Compiling[0m half v2.7.1
[1m[92m   Compiling[0m ciborium-ll v0.2.2
[1m[92m   Compiling[0m rstest_macros v0.28.0
[1m[92m   Compiling[0m fluent v0.17.0
[1m[92m   Compiling[0m ariadne v0.6.0
[1m[92m   Compiling[0m os_display v0.1.4
[1m[92m   Compiling[0m itertools v0.10.5
[1m[92m   Compiling[0m getrandom v0.2.17
[1m[92m   Compiling[0m glob v0.3.4
[1m[92m   Compiling[0m predicates-core v1.0.10
[1m[92m   Compiling[0m cast v0.3.0
[1m[92m   Compiling[0m dunce v1.0.5
[1m[92m   Compiling[0m rlimit v0.11.0
[1m[92m   Compiling[0m cpufeatures v0.3.0
[1m[92m   Compiling[0m chacha20 v0.10.1
[1m[92m   Compiling[0m ciborium v0.2.2
[1m[92m   Compiling[0m rayon v1.12.0
[1m[92m   Compiling[0m criterion-plot v0.5.0
[1m[92m   Compiling[0m proc-macro-crate v3.5.0
[1m[92m   Compiling[0m plotters v0.3.7
[1m[92m   Compiling[0m tinytemplate v1.2.1
[1m[92m   Compiling[0m nix v0.30.1
[1m[92m   Compiling[0m is-terminal v0.4.17
[1m[92m   Compiling[0m onig_sys v69.9.3
[1m[92m   Compiling[0m futures-core v0.3.33
[1m[92m   Compiling[0m difflib v0.4.0
[1m[92m   Compiling[0m link-section v0.19.3
[1m[92m   Compiling[0m oorandom v11.1.5
[1m[92m   Compiling[0m termtree v0.5.1
[1m[92m   Compiling[0m relative-path v1.9.3
[1m[92m   Compiling[0m assert_cmd v2.2.2
[1m[92m   Compiling[0m linktime-proc-macro v0.2.3
[1m[92m   Compiling[0m futures-task v0.3.33
[1m[92m   Compiling[0m codspeed-criterion-compat v4.7.0
[1m[92m   Compiling[0m bitflags v1.3.2
[1m[92m   Compiling[0m diff v0.1.13
[1m[92m   Compiling[0m fastrand v2.5.0
[1m[92m   Compiling[0m iana-time-zone v0.1.65
[1m[92m   Compiling[0m pin-project-lite v0.2.17
[1m[92m   Compiling[0m anes v0.1.6
[1m[92m   Compiling[0m parse_datetime v0.17.0
[1m[92m   Compiling[0m futures-util v0.3.33
[1m[92m   Compiling[0m codspeed-criterion-compat-walltime v4.7.0
[1m[92m   Compiling[0m tempfile v3.27.0
[1m[92m   Compiling[0m ctor v1.0.13
[1m[92m   Compiling[0m chrono v0.4.45
[1m[92m   Compiling[0m pretty_assertions v1.4.1
[1m[92m   Compiling[0m faccess v0.2.4
[1m[92m   Compiling[0m predicates v3.1.4
[1m[92m   Compiling[0m predicates-tree v1.0.13
[1m[92m   Compiling[0m argmax v0.4.0
[1m[92m   Compiling[0m onig v6.5.3
[1m[92m   Compiling[0m rand v0.10.2
[1m[92m   Compiling[0m xattr v1.6.1
[1m[92m   Compiling[0m itertools v0.15.0
[1m[92m   Compiling[0m wait-timeout v0.2.1
[1m[92m   Compiling[0m futures-timer v3.0.4
[1m[92m   Compiling[0m uutests v0.12.0
[1m[92m   Compiling[0m rstest v0.28.0
[1m[92m   Compiling[0m filetime v0.2.29
[1m[92m   Compiling[0m findutils v0.11.0 (/build/source)
[1m[92m    Finished[0m `release` profile [optimized] target(s) in 4m 17s
[1m[92m     Running[0m unittests src/lib.rs (target/x86_64-unknown-linux-gnu/release/build/findutils/9b8802be1865a084/out/findutils-9b8802be1865a084)

running 269 tests
test find::error::tests::display_is_the_bare_message ... ok
test find::error::tests::edit_distance_counts_single_edits ... ok
test find::matchers::delete::tests::delete_matcher ... ok
test find::error::tests::shift_leaves_indexless_and_foreign_errors_alone ... ok
test find::matchers::empty::tests::empty_directories ... ok
test find::error::tests::closest_match_finds_plausible_typos ... ok
test find::matchers::empty::tests::empty_file_vs_empty_directory ... ok
Error getting contents of /build/non_readable_directory5Dah56/unreadable: Permission denied (os error 13)
test find::matchers::empty::tests::non_readable_directory ... ok
test find::matchers::exec::tests::absolute_path_entries_are_accepted ... ok
test find::matchers::exec::tests::dot_path_entry_is_rejected ... ok
test find::error::tests::closest_match_rejects_short_input ... ok
test find::matchers::exec::tests::empty_path_entries_are_rejected ... ok
test find::error::tests::closest_match_rejects_distant_input ... ok
test find::matchers::exec::tests::relative_path_entry_is_rejected ... ok
test find::matchers::glob::tests::caseless_matches ... ok
test find::error::tests::render_without_an_index_draws_nothing ... ok
test find::matchers::access::tests::access_matcher ... ok
test find::matchers::glob::tests::invalid_brackets ... ok
test find::matchers::glob::tests::literals ... ok
test find::error::tests::shift_moves_the_index_and_composes ... ok
test find::matchers::empty::tests::empty_files ... ok
test find::matchers::glob::tests::complex_brackets ... ok
test find::matchers::glob::tests::regex_special ... ok
test find::matchers::glob::tests::malformed_posix_class_with_multibyte_char ... ok
test find::matchers::glob::tests::valid_brackets ... ok
test find::matchers::glob::tests::wildcards ... ok
test find::matchers::glob::tests::escapes ... ok
test find::matchers::glob::tests::incomplete_escape ... ok
test find::matchers::glob::tests::incomplete_escape_matches ... ok
test find::matchers::group::tests::test_group_matcher ... ok
test find::matchers::glob::tests::pattern_matches ... ok
test find::matchers::lname::tests::matches_against_link_target ... ok
test find::matchers::logical_matchers::tests::and_has_side_effects_works ... ok
test find::matchers::logical_matchers::tests::false_has_side_effects_works ... ok
test find::matchers::logical_matchers::tests::list_has_side_effects_works ... ok
test find::matchers::logical_matchers::tests::not_has_side_effects_works ... ok
test find::matchers::logical_matchers::tests::list_matches_works ... ok
test find::matchers::logical_matchers::tests::or_has_side_effects_works ... ok
test find::matchers::logical_matchers::tests::or_matches_works ... ok
test find::matchers::logical_matchers::tests::or_quit_works ... ok
test find::matchers::logical_matchers::tests::list_quit_works ... ok
test find::matchers::logical_matchers::tests::true_has_side_effects_works ... ok
test find::matchers::logical_matchers::tests::true_matches_works ... ok
test find::matchers::name::tests::caseless_matches_against_link_file_name ... ok
test find::matchers::logical_matchers::tests::and_matches_works ... ok
test find::matchers::logical_matchers::tests::and_quit_works ... ok
test find::matchers::logical_matchers::tests::false_matches_works ... ok
test find::matchers::logical_matchers::tests::not_matches_works ... ok
test find::matchers::name::tests::matching_with_right_case_returns_true ... ok
test find::matchers::name::tests::matching_with_wrong_case_returns_false ... ok
test find::matchers::name::tests::not_matching_returns_false ... ok
test find::matchers::name::tests::only_one_slash ... ok
test find::matchers::name::tests::slash_match_returns_true ... ok
test find::matchers::path::tests::caseless_matching ... ok
test find::matchers::path::tests::matching_against_whole_path ... ok
test find::matchers::path::tests::not_matching_against_just_name ... ok
test find::matchers::path::tests::not_matching_against_wrong_case ... ok
test find::matchers::perm::tests::comparison_type_matching ... ok
test find::matchers::perm::tests::parsing_directory_symbolic_modes ... ok
test find::matchers::perm::tests::parsing_fails ... ok
test find::matchers::name::tests::caseless_matching_with_wrong_case_returns_true ... ok
test find::matchers::perm::tests::parsing_human_readable_multiple_bits ... ok
test find::matchers::perm::tests::parsing_human_readable_multiple_categories ... ok
test find::matchers::perm::tests::parsing_human_readable_set_id_bits ... ok
test find::matchers::perm::tests::parsing_human_readable_sticky_bit ... ok
test find::matchers::perm::tests::parsing_octal ... ok
test find::matchers::perm::tests::parsing_prefix ... ok
test find::matchers::perm::tests::perm_matches ... ok
Error writing "./test_data/simple/abbbc" for Bad file descriptor (os error 9)
test find::matchers::printer::tests::prints_error_message ... ok
test find::matchers::printer::tests::prints_newline ... ok
test find::matchers::printer::tests::prints_null ... ok
test find::matchers::perm::tests::parsing_human_readable_individual_bits ... ok
test find::matchers::perm::tests::parsing_failure_names_the_mode ... ok
test find::matchers::name::tests::matches_against_link_file_name ... ok
test find::matchers::printf::tests::print_propagates_output_errors ... ok
findutils-9b8802be1865a084: 'standard output': other error
test find::matchers::name::tests::caseless_matching_with_right_case_returns_true ... ok
test find::matchers::name::tests::caseless_not_matching_returns_false ... ok
test find::matchers::lname::tests::caseless_matches_against_link_target ... ok
test find::matchers::fs::tests::test_fs_matcher ... ok
test find::matchers::printf::tests::handles_output_errors ... ok
test find::matchers::printf::tests::test_parse_basics ... ok
test find::matchers::printf::tests::test_parse_formatting ... ok
test find::matchers::printf::tests::test_parse_formatting_justified ... ok
test find::matchers::printf::tests::test_printf_basic_types ... ok
test find::matchers::printf::tests::test_printf_justified ... ok
test find::matchers::printf::tests::test_parse_escapes ... ok
test find::matchers::printf::tests::test_printf_paths ... ok
test find::matchers::printf::tests::test_printf_paths_in_subdir ... ok
test find::matchers::printf::tests::test_printf_precision_and_flags ... ok
test find::matchers::printf::tests::test_parse_octal_escape_before_multibyte_char ... ok
test find::matchers::printf::tests::test_parse_multibyte_char_after_directive ... ok
test find::matchers::printf::tests::test_printf_precision_big_and_depth_zero ... ok
test find::matchers::printf::tests::test_printf_symlinks ... ok
test find::matchers::printf::tests::test_parse_precision_and_flags ... ok
test find::matchers::printf::tests::test_printf_ctime_pads_day_with_space ... ok
test find::matchers::printf::tests::test_printf_depth ... ok
test find::matchers::printf::tests::test_printf_size ... ok
test find::matchers::printf::tests::test_printf_precision_and_width_count_bytes ... ok
test find::matchers::printf::tests::test_printf_backslash_c_stops_the_format ... ok
test find::matchers::printf::tests::test_printf_special_types ... ok
test find::matchers::printf::tests::test_printf_time_plus_format ... ok
test find::matchers::printf::tests::test_printf_unrecognized_directive_keeps_its_text ... ok
test find::matchers::printf::tests::test_printf_times ... ok
test find::matchers::printf::tests::test_printf_user_group ... ok
test find::matchers::prune::tests::only_skips_directories ... ok
test find::matchers::quit::tests::quits_when_matched ... ok
test find::matchers::regex::tests::case_insensitive_matching ... ok
test find::matchers::regex::tests::case_sensitive_matching ... ok
test find::matchers::regex::tests::emacs_regex ... ok
test find::matchers::regex::tests::posix_basic_regex ... ok
test find::matchers::regex::tests::posix_extended_regex ... ok
test find::matchers::samefile::tests::test_follow ... ok
test find::matchers::prune::tests::file_type_matcher ... ok
test find::matchers::size::tests::size_matcher_zero_byte_file ... ok
test find::matchers::size::tests::test_byte_size_to_unit_size ... ok
test find::matchers::samefile::tests::test_samefile ... ok
test find::matchers::size::tests::unit_from_string ... ok
test find::matchers::stat::tests::inode_matcher ... ok
test find::matchers::stat::tests::links_matcher ... ok
test find::matchers::tests::build_top_level_exec_not_enough_args ... ok
test find::matchers::tests::build_top_level_exec_plus_semicolon ... ok
test find::matchers::tests::build_top_level_exec_should_eat_args ... ok
test find::matchers::size::tests::size_matcher_bad_unit ... ok
test find::matchers::tests::build_top_level_matcher_and_without_expr1 ... ok
test find::matchers::size::tests::size_matcher ... ok
test find::matchers::size::tests::size_matcher_boundary_values ... ok
test find::matchers::tests::build_top_level_matcher_brackets_work ... ok
test find::matchers::tests::build_top_level_matcher_can_use_bracket_as_arg ... ok
test find::matchers::tests::build_top_level_matcher_dash_a_works ... ok
test find::matchers::tests::build_top_level_matcher_expression_empty_parentheses ... ok
test find::matchers::tests::build_top_level_matcher_follow_config ... ok
test find::matchers::tests::build_top_level_matcher_and_works ... ok
test find::matchers::tests::build_top_level_matcher_and_without_expr2 ... ok
test find::matchers::tests::build_top_level_matcher_bad_ctime_value ... ok
test find::matchers::tests::build_top_level_matcher_list_without_expr2 ... ok
test find::matchers::tests::build_top_level_matcher_list_works ... ok
test find::matchers::tests::build_top_level_matcher_missing_args ... ok
test find::matchers::tests::build_top_level_matcher_name ... ok
test find::matchers::tests::build_top_level_matcher_not ... ok
test find::matchers::tests::build_top_level_matcher_not_and_brackets_work ... ok
test find::matchers::tests::build_top_level_matcher_not_double_negation ... ok
test find::matchers::tests::build_top_level_matcher_not_enough_brackets ... ok
test find::matchers::tests::build_top_level_matcher_not_needs_expression ... ok
test find::matchers::tests::build_top_level_matcher_operator_without_operand ... ok
test find::matchers::tests::build_top_level_matcher_list_without_expr1 ... ok
test find::matchers::tests::build_top_level_matcher_help_invalid ... ok
test find::matchers::tests::build_top_level_matcher_perm_bad ... ok
test find::matchers::tests::build_top_level_matcher_or_without_expr2 ... ok
test find::matchers::tests::build_top_level_matcher_or_without_expr1 ... ok
test find::matchers::tests::build_top_level_matcher_version_invalid ... ok
test find::matchers::tests::build_top_level_matcher_perm ... ok
test find::matchers::tests::build_top_level_matcher_or_works ... ok
test find::matchers::tests::build_top_level_matcher_iname ... ok
test find::matchers::tests::build_top_level_matcher_option_logical ... ok
test find::matchers::tests::build_top_level_ok_missing_semicolon ... ok
test find::matchers::tests::build_top_level_ok_not_enough_args ... ok
test find::matchers::tests::build_top_level_ok_parses_correctly ... ok
test find::matchers::tests::comparable_value_imatches ... ok
test find::matchers::tests::comparable_value_matches ... ok
test find::matchers::tests::build_top_level_multi_exec_too_many_holders ... ok
test find::matchers::tests::build_top_level_matcher_rejects_invalid_newer_predicate ... ok
test find::matchers::tests::build_top_level_matcher_rejects_unknown_predicate ... ok
test find::matchers::tests::expression_errors_point_at_the_offending_argument ... ok
test find::matchers::tests::convert_arg_to_comparable_value_test ... ok
test find::matchers::tests::get_or_create_file_test ... ok
test find::matchers::tests::parse_date_str_to_timestamps_test ... ok
test find::matchers::tests::build_top_level_ok_matches_with_confirmation ... ok
test find::matchers::tests::build_top_level_matcher_too_many_brackets ... ok
test find::matchers::tests::convert_exception_arg_to_comparable_value_test ... ok
test find::matchers::tests::parse_str_to_newer_args_test ... ok
test find::matchers::time::tests::file_time_matcher_with_daystart ... ok
test find::matchers::time::tests::file_time_matcher ... ok
test find::matchers::time::tests::get_local_midnight ... ok
test find::matchers::tests::unknown_predicates_suggest_a_close_match ... ok
test find::matchers::time::tests::file_age_range_matcher ... ok
test find::matchers::time::tests::newer_matcher ... ok
test find::matchers::type_matcher::tests::dir_type_matcher ... ok
test find::matchers::type_matcher::tests::file_type_matcher ... ok
test find::matchers::type_matcher::tests::type_matcher_multiple_valid_types ... ok
test find::matchers::type_matcher::tests::unix_extra_type_matcher ... ok
test find::matchers::type_matcher::tests::xtype_file ... ok
test find::matchers::type_matcher::tests::xtype_link ... ok
test find::matchers::type_matcher::tests::xtype_loop ... ok
test find::matchers::time::tests::newer_option_matcher ... ok
test find::matchers::type_matcher::tests::xtype_matcher_mixed_types_with_symlinks ... ok
test find::matchers::type_matcher::tests::cant_create_with_invalid_pattern ... ok
test find::matchers::type_matcher::tests::link_type_matcher ... ok
test find::matchers::time::tests::newer_time_matcher_is_strict_and_signed ... ok
test find::tests::find_atime ... ok
test find::matchers::user::tests::test_user_matcher ... ok
test find::matchers::type_matcher::tests::chained_arguments_type ... ok
test find::tests::find_ilname_links ... ok
test find::tests::find_lname_links ... ok
test find::tests::find_main_not_depth_first ... ok
test find::tests::find_main_depth_first ... ok
test find::tests::find_maxdepth ... ok
test find::tests::find_ctime ... ok
test find::tests::find_maxdepth_depth_first ... ok
test find::tests::find_maxdepth_and ... ok
test find::tests::find_amin_cmin_mmin ... ok
test find::tests::find_fprintf ... ok
test find::tests::find_fprinter ... ok
test find::tests::find_name_links ... ok
test find::tests::find_mindepth ... ok
test find::tests::find_mindepth_depth_first ... ok
test find::tests::find_mindepth_greater_than_maxdepth ... ok
test find::tests::find_newer ... ok
test find::tests::find_print_then_quit ... ok
test find::tests::find_mtime ... ok
test find::tests::find_zero_maxdepth ... ok
test find::tests::find_zero_maxdepth_depth_first ... ok
test find::tests::parse_args_handles_single_dash ... ok
test find::tests::parse_args_bad_flag ... ok
test find::tests::find_prune ... ok
test find::tests::find_size ... ok
test find::tests::parse_l_flag ... ok
test find::tests::parse_double_dash_then_flag ... ok
test find::tests::parse_flag_then_double_dash ... ok
test find::tests::parse_h_flag ... ok
test find::tests::parse_optimize_flag ... ok
test find::tests::test_find_newer_xy_empty_time_parameter ... ok
findutils-9b8802be1865a084: This system does not provide a way to find the birth time of a file.
findutils-9b8802be1865a084: This system does not provide a way to find the birth time of a file.
findutils-9b8802be1865a084: This system does not provide a way to find the birth time of a file.
test find::tests::test_find_newer_xy_have_not_birthed_time_filesystem ... ok
findutils-9b8802be1865a084: I cannot figure out how to interpret ‘2037, jan 01’ as a date or time
findutils-9b8802be1865a084: I cannot figure out how to interpret ‘2037, jan 01’ as a date or time
findutils-9b8802be1865a084: I cannot figure out how to interpret ‘2037, jan 01’ as a date or time
test find::tests::parse_p_flag ... ok
test find::tests::test_find_newer_xy_error_time ... ok
test find::tests::test_follow ... ok
test find::tests::test_find_newer_xy_after_changed_time ... ok
findutils-9b8802be1865a084test find::tests::test_daystart ... ok
test find::tests::test_ls ... ok
: Expected a decimal integer (with optional + or - prefix) argument to -gid, but got `'
Error: ./test_data/links/link-loop: Too many levels of symbolic links (os error 40)
test find::tests::test_find_newer_xy_all_args ... ok
test find::tests::test_h_flag ... ok
test find::tests::test_l_flag ... ok
findutils-9b8802be1865a084: Expected a decimal integer (with optional + or - prefix) argument to -gid, but got `a'
findutils-9b8802be1865a084: Argument to -group is empty, but should be a group name
test find::tests::test_noleaf ... ok
test find::tests::test_fs_matcher ... ok
test find::tests::test_nouser_predicate ... ok
test find::tests::test_nogroup_predicate ... ok
findutils-9b8802be1865a084: invalid group name or GID argument to -group: ' '
test find::tests::test_group_predicate ... ok
test find::tests::test_p_flag ... ok
test locate::tests::db_too_old_ignores_max_age_beyond_i64 ... ok
test locate::tests::db_too_old_ignores_max_age_beyond_chrono_range ... ok
test locate::tests::path_exists_broken_symlink ... ok
test locate::tests::path_exists_regular_file ... ok
test locate::tests::statistics_print_reports_write_errors_instead_of_panicking ... ok
test tests::split_paths_empty_list ... ok
test tests::split_paths_single_entry ... ok
findutils-9b8802be1865a084: Expected a decimal integer (with optional + or - prefix) argument to -uid, but got `'
test locate::tests::path_exists_missing ... ok
test xargs::tests::test_args_limiter_asks_cursor ... ok
test xargs::tests::test_byte_delimited_reader ... ok
test xargs::tests::test_byte_delimited_reader_broken_pipe ... ok
test xargs::tests::test_chars_limiter ... ok
test xargs::tests::test_chars_limiter_asks_cursor ... ok
test xargs::tests::test_default_chars_limiter_caps_system_limit ... ok
test xargs::tests::test_delimiter_parsing ... ok
test xargs::tests::test_eof_argument_reader ... ok
test xargs::tests::test_lines_limiter ... ok
test xargs::tests::test_lines_limiter_asks_cursor ... ok
test xargs::tests::test_reader_consecutive_broken_pipe_limit ... ok
test xargs::tests::test_whitespace_delimited_reader ... ok
test locate::tests::db_too_old_compares_ordinary_ages ... ok
findutils-9b8802be1865a084: Expected a decimal integer (with optional + or - prefix) argument to -uid, but got `a'
findutils-9b8802be1865a084: The argument to -user should not be empty
findutils-9b8802be1865a084: invalid user name or UID argument to -user: ' '
test xargs::tests::test_args_limiter ... ok
test xargs::tests::test_whitespace_delimited_reader_only_blanks_separate ... ok
test find::tests::test_user_predicate ... ok
test xargs::tests::test_whitespace_delimited_reader_quoted_empty_arguments ... ok
Error: ./test_data/no_permission: Permission denied (os error 13)
test tests::split_paths_keeps_empty_entries ... ok
test xargs::tests::test_whitespace_delimited_reader_broken_pipe ... ok
test xargs::tests::test_whitespace_delimited_reader_whole_lines ... ok
test xargs::tests::test_whitespace_delimited_reader_trailing_blanks ... ok
test find::tests::test_no_permission_file_error ... ok
test find::matchers::time::tests::newer_time_matcher ... ok
test find::matchers::time::tests::file_time_matcher_modified_changed_accessed ... ok

test result: ok. 269 passed; 0 failed; 0 ignored; 0 measured; 3 filtered out; finished in 6.04s

[1m[92m     Running[0m unittests src/find/main.rs (target/x86_64-unknown-linux-gnu/release/build/findutils/b1c58f22b2218c73/out/find-b1c58f22b2218c73)

running 2 tests
test tests::collects_valid_utf8_args ... ok
test tests::non_utf8_arg_is_rejected_not_panicking ... ok

test result: ok. 2 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

[1m[92m     Running[0m unittests src/locate/main.rs (target/x86_64-unknown-linux-gnu/release/build/findutils/5a8b9bbd5887a713/out/locate-5a8b9bbd5887a713)

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

[1m[92m     Running[0m unittests src/testing/commandline/main.rs (target/x86_64-unknown-linux-gnu/release/build/findutils/9441a471fcedae27/out/testing_commandline-9441a471fcedae27)

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

[1m[92m     Running[0m unittests src/updatedb/main.rs (target/x86_64-unknown-linux-gnu/release/build/findutils/e22468e3eb8fee99/out/updatedb-e22468e3eb8fee99)

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

[1m[92m     Running[0m unittests src/xargs/main.rs (target/x86_64-unknown-linux-gnu/release/build/findutils/d805a7258a987bcf/out/xargs-d805a7258a987bcf)

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.00s

[1m[92m     Running[0m tests/db_tests.rs (target/x86_64-unknown-linux-gnu/release/build/findutils/32cf068bf91c7803/out/db_tests-32cf068bf91c7803)

running 31 tests
test test_default_database_paths ... ok
test test_locate_invalid_db ... ok
test test_locate_all ... ok
test test_locate_all_regex ... ok
test test_locate_existing ... ok
test test_locate_invalid_flag ... ok
test test_locate_invalid_regex ... ok
test test_locate_no_matches_basename ... ok
test test_locate_no_matches ... ok
test test_locate_large_max_database_age ... ok
test test_locate_match_basename ... ok
test test_locate_match ... ok
test test_locate_regex::case_2 ... ok
test test_locate_outdated_db ... ok
test test_locate_one_byte_db ... ok
test test_locate_non_utf8_argument ... ok
test test_locate_print_help ... ok
test test_locate_non_existing ... ok
test test_locate_regex::case_1 ... ok
test test_locate_regex::case_4 ... ok
test test_locate_statistics ... ok
test test_locate_split_database_paths ... ok
test test_locate_regex::case_3 ... ok
test test_updatedb_empty_prune ... ok
test test_locate_version ... ok
test test_updatedb_invalid_flag ... ok
test test_updatedb_non_utf8_argument ... ok
test test_updatedb_version ... ok
test test_updatedb ... ok
test test_updatedb_output_create_error ... ok
test test_updatedb_locate_roundtrip ... ok

test result: ok. 31 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.04s

[1m[92m     Running[0m tests/exec_unit_tests.rs (target/x86_64-unknown-linux-gnu/release/build/findutils/677ef1245f2435bb/out/exec_unit_tests-677ef1245f2435bb)

running 15 tests
Failed to run /build/source/target/x86_64-unknown-linux-gnu/release/build/findutils/677ef1245f2435bb/out/testing-commandline: No such file or directory (os error 2)
test matching_fails_if_executable_fails ... FAILED
Failed to run /build/source/target/x86_64-unknown-linux-gnu/release/build/findutils/677ef1245f2435bb/out/testing-commandline: No such file or directory (os error 2)
test matching_executes_code_in_files_directory ... FAILED
Failed to run /build/source/target/x86_64-unknown-linux-gnu/release/build/findutils/677ef1245f2435bb/out/testing-commandline: No such file or directory (os error 2)
test matching_executes_code ... FAILED
Failed to run /build/source/target/x86_64-unknown-linux-gnu/release/build/findutils/677ef1245f2435bb/out/testing-commandline: No such file or directory (os error 2)
Failed to run /build/source/target/x86_64-unknown-linux-gnu/release/build/findutils/677ef1245f2435bb/out/testing-commandline: No such file or directory (os error 2)
Failed to run /build/source/target/x86_64-unknown-linux-gnu/release/build/findutils/677ef1245f2435bb/out/testing-commandline: No such file or directory (os error 2)
test multi_set_exit_code_if_executable_fails ... FAILED
test execdir_in_root_directory ... FAILED
test matching_multi_executes_code ... FAILED
Failed to run /build/source/target/x86_64-unknown-linux-gnu/release/build/findutils/677ef1245f2435bb/out/testing-commandline: No such file or directory (os error 2)
test execdir_multi_in_current_directory ... Failed to run 1337: No such file or directory (os error 2)
FAILED
test multi_set_exit_code_if_command_fails ... ok
Failed to run /build/source/target/x86_64-unknown-linux-gnu/release/build/findutils/677ef1245f2435bb/out/testing-commandline: No such file or directory (os error 2)
Failed to run /build/source/target/x86_64-unknown-linux-gnu/release/build/findutils/677ef1245f2435bb/out/testing-commandlinetest matching_embedded_filename ... : FAILEDNo such file or directory
 (os error 2)test ok_skips_when_declined ... 
ok
Failed to run /build/source/target/x86_64-unknown-linux-gnu/release/build/findutils/677ef1245f2435bb/out/testing-commandline: No such file or directory (os error 2)
test execdir_in_current_directory ... FAILED
test ok_returns_false_when_command_fails ... FAILED
Failed to run /build/source/target/x86_64-unknown-linux-gnu/release/build/findutils/677ef1245f2435bb/out/testing-commandline: No such file or directory (os error 2)
test okdir_executes_in_parent_dir_when_confirmed ... FAILED
Failed to run /build/source/target/x86_64-unknown-linux-gnu/release/build/findutils/677ef1245f2435bb/out/testing-commandline: No such file or directory (os error 2)
test ok_executes_when_confirmed ... FAILED
Failed to run /build/source/target/x86_64-unknown-linux-gnu/release/build/findutils/677ef1245f2435bb/out/testing-commandline: No such file or directory (os error 2)
test placeholder_in_utility_name ... FAILED

failures:

---- matching_fails_if_executable_fails stdout ----

thread 'matching_fails_if_executable_fails' (3549) panicked at tests/exec_unit_tests.rs:214:59:
Failed to open output file: Os { code: 2, kind: NotFound, message: "No such file or directory" }
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace

---- matching_executes_code_in_files_directory stdout ----

thread 'matching_executes_code_in_files_directory' (3548) panicked at tests/exec_unit_tests.rs:72:5:
assertion failed: matcher.matches(&abbbc, &mut deps.new_matcher_io())

---- matching_executes_code stdout ----

thread 'matching_executes_code' (3547) panicked at tests/exec_unit_tests.rs:41:5:
assertion failed: matcher.matches(&abbbc, &mut deps.new_matcher_io())

---- multi_set_exit_code_if_executable_fails stdout ----

thread 'multi_set_exit_code_if_executable_fails' (3557) panicked at tests/exec_unit_tests.rs:362:59:
Failed to open output file: Os { code: 2, kind: NotFound, message: "No such file or directory" }

---- execdir_in_root_directory stdout ----

thread 'execdir_in_root_directory' (3544) panicked at tests/exec_unit_tests.rs:174:5:
assertion failed: matcher.matches(&root_dir_entry, &mut deps.new_matcher_io())

---- matching_multi_executes_code stdout ----

thread 'matching_multi_executes_code' (3550) panicked at tests/exec_unit_tests.rs:294:59:
Failed to open output file: Os { code: 2, kind: NotFound, message: "No such file or directory" }

---- execdir_multi_in_current_directory stdout ----

thread 'execdir_multi_in_current_directory' (3545) panicked at tests/exec_unit_tests.rs:328:59:
Failed to open output file: Os { code: 2, kind: NotFound, message: "No such file or directory" }

---- matching_embedded_filename stdout ----

thread 'matching_embedded_filename' (3546) panicked at tests/exec_unit_tests.rs:103:5:
assertion failed: matcher.matches(&abbbc, &mut deps.new_matcher_io())

---- execdir_in_current_directory stdout ----

thread 'execdir_in_current_directory' (3543) panicked at tests/exec_unit_tests.rs:136:5:
assertion failed: matcher.matches(&current_dir_entry, &mut deps.new_matcher_io())

---- ok_returns_false_when_command_fails stdout ----

thread 'ok_returns_false_when_command_fails' (3565) panicked at tests/exec_unit_tests.rs:517:5:
assertion failed: temp_dir.path().join("1.txt").exists()

---- okdir_executes_in_parent_dir_when_confirmed stdout ----

thread 'okdir_executes_in_parent_dir_when_confirmed' (3567) panicked at tests/exec_unit_tests.rs:474:5:
assertion failed: matcher.matches(&abbbc, &mut deps.new_matcher_io())

---- ok_executes_when_confirmed stdout ----

thread 'ok_executes_when_confirmed' (3563) panicked at tests/exec_unit_tests.rs:412:5:
assertion failed: matcher.matches(&abbbc, &mut deps.new_matcher_io())

---- placeholder_in_utility_name stdout ----

thread 'placeholder_in_utility_name' (3568) panicked at tests/exec_unit_tests.rs:256:5:
matcher should resolve {} to the binary path and run it


failures:
    execdir_in_current_directory
    execdir_in_root_directory
    execdir_multi_in_current_directory
    matching_embedded_filename
    matching_executes_code
    matching_executes_code_in_files_directory
    matching_fails_if_executable_fails
    matching_multi_executes_code
    multi_set_exit_code_if_executable_fails
    ok_executes_when_confirmed
    ok_returns_false_when_command_fails
    okdir_executes_in_parent_dir_when_confirmed
    placeholder_in_utility_name

test result: FAILED. 2 passed; 13 failed; 0 ignored; 0 measured; 0 filtered out; finished in 0.01s

[1m[91merror[0m: test failed, to rerun pass `--test exec_unit_tests`
```

### Additional context

_No response_

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.68, NixOS, 27.05 (Axolotl), 27.05.20261216.23bf328`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.6`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/store/5q9z4gxizaxcifgzyvg7nzccqi2chxm5-source`

### Notify maintainers

@Defelo @kybe236

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)


### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/608743
