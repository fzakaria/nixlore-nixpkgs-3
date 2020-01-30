From: "evanjs" <evanjs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nushell: 0.8.0 -> 0.9.0
Date: Thu, 30 Jan 2020 04:22:37 +0000
Message-ID: <78782.c580076670@nixpkgs.nixlore.dev>
In-Reply-To: <78782@nixpkgs.nixlore.dev>
References: <78782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78782#issuecomment-580076670
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A little further with
`checkPhase = stdenv.lib.optional withStableFeatures "cargo test --features=stable";`

output from build
```
running 53 tests
test commands::classified::external::tests::adds_quotes_to_argument_to_be_passed_in ... ok
test commands::classified::external::tests::checks_contains_whitespace_from_argument_to_be_passed_in ... ok
test commands::classified::external::tests::does_not_expand_tilde_if_tilde_is_not_first_character ... ok
test commands::classified::external::tests::checks_quotes_from_argument_to_be_passed_in ... ok
test commands::classified::external::tests::expands_tilde_if_starts_with_tilde_character ... ok
test commands::classified::external::tests::strips_quotes_from_argument_to_be_passed_in ... ok
test commands::from_ssv::tests::it_deals_with_single_column_input ... ok
test commands::from_ssv::tests::it_allows_a_predefined_number_of_spaces ... ok
test commands::from_ssv::tests::it_trims_empty_and_whitespace_only_lines ... ok
test commands::from_ssv::tests::it_trims_remaining_separator_space ... ok
test commands::from_ssv::tests::it_keeps_empty_columns ... ok
test commands::classified::external::tests::identifies_command_not_found ... ok
test commands::from_ssv::tests::it_uses_the_full_final_column ... ok
test commands::from_ssv::tests::it_returns_none_given_an_empty_string ... ok
test commands::from_ssv::tests::it_uses_first_row_as_data_when_headerless ... ok
test commands::from_ssv::tests::it_handles_empty_values_when_headerless_and_aligned_columns ... ok
test commands::from_xml::tests::parses_empty_element ... ok
test commands::from_xml::tests::parses_element_with_attribute ... ok
test commands::from_xml::tests::parses_element_with_text ... ok
test commands::from_xml::tests::parses_element_with_multiple_attributes ... ok
test commands::from_xml::tests::parses_element_with_attribute_and_element ... ok
test commands::from_ssv::tests::input_is_parsed_correctly_if_either_option_works ... ok
test commands::from_xml::tests::parses_element_with_elements ... ok
test data::base::tests::gets_matching_field_from_a_row ... ok
test data::base::tests::gets_matching_field_from_nested_rows_inside_a_row ... ok
test data::base::tests::gets_first_matching_field_from_rows_with_same_field_inside_a_table ... ok
test deserializer::tests::check_type_name_properties ... ok
test data::base::tests::column_path_that_contains_just_a_number_gets_a_row_from_a_row ... ok
test commands::split_by::tests::errors_if_key_within_some_inner_table_is_missing ... ok
test commands::group_by::tests::groups_table_by_country_column ... ok
test data::base::tests::replaces_matching_field_from_a_row ... ok
test data::base::tests::replaces_matching_field_from_nested_rows_inside_a_row ... ok
test data::base::tests::column_path_that_contains_just_a_number_gets_a_row_from_a_table ... ok
test utils::data_processing::tests::evaluator_fetches_by_column_if_supplied_a_column_name ... ok
test data::base::tests::replaces_matching_field_from_rows_inside_a_table ... ok
test utils::data_processing::tests::evaluator_returns_1_if_no_column_name_given ... ok
test commands::group_by::tests::groups_table_by_date_column ... ok
test env::environment::tests::picks_up_path_variables_from_configuration ... ok
test utils::data_processing::tests::reducer_computes_given_a_sum_command ... ok
test env::environment::tests::picks_up_environment_variables_from_configuration ... ok
test utils::tests::prepares_and_decorates_value_filesystemlike_sources ... ok
test env::environment::tests::does_not_update_env_variable_if_it_exists ... FAILED
test env::environment::tests::updates_path_variable ... FAILED
test env::environment::tests::updates_env_variable ... FAILED
test utils::tests::prepares_and_decorates_filesystem_source_files ... ok
test utils::data_processing::tests::show_columns_sorted_given_a_column_to_sort_by ... ok
test utils::tests::recognizes_if_path_exists_in_value_filesystemlike_sources ... ok
test commands::split_by::tests::splits_inner_tables_by_key ... ok
test utils::data_processing::tests::reducer_computes ... ok
test utils::data_processing::tests::maps_and_gets_max_value ... ok
test utils::data_processing::tests::evaluates_the_tables_with_custom_evaluator ... ok
test utils::data_processing::tests::evaluates_the_tables ... ok
test utils::data_processing::tests::sorts_the_tables ... ok

failures:

---- env::environment::tests::does_not_update_env_variable_if_it_exists stdout ----
thread 'env::environment::tests::does_not_update_env_variable_if_it_exists' panicked at 'assertion failed: `(left == right)`
  left: `Some(Value { value: Row(Dictionary { entries: {"SHELL": Value { value: Primitive(String("/usr/bin/sh")), tag: Tag { anchor: None, span: Span { start: 0, end: 0 } } }} }), tag: Tag { anchor: None, span: Span { start: 0, end: 0 } } })`,
 right: `Some(Value { value: Row(Dictionary { entries: {"SHELL": Value { value: Primitive(String("/usr/bin/you_already_made_the_nu_choice")), tag: Tag { anchor: None, span: Span { start: 0, end: 0 } } }} }), tag: Tag { anchor: None, span: Span { start: 0, end: 0 } } })`', src/env/environment.rs:246:13

---- env::environment::tests::updates_path_variable stdout ----
thread 'env::environment::tests::updates_path_variable' panicked at 'assertion failed: `(left == right)`
  left: `Some(Value { value: Table([Value { value: Primitive(String("/path/to/be/added")), tag: Tag { anchor: None, span: Span { start: 0, end: 0 } } }]), tag: Tag { anchor: None, span: Span { start: 0, end: 0 } } })`,
 right: `Some(Value { value: Table([Value { value: Primitive(String("/path/to/be/added")), tag: Tag { anchor: None, span: Span { start: 0, end: 0 } } }, Value { value: Primitive(String("/Users/andresrobalino/.volta/bin")), tag: Tag { anchor: None, span: Span { start: 0, end: 0 } } }, Value { value: Primitive(String("/users/mosqueteros/bin")), tag: Tag { anchor: None, span: Span { start: 0, end: 0 } } }]), tag: Tag { anchor: None, span: Span { start: 0, end: 0 } } })`', src/env/environment.rs:277:13
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace.

---- env::environment::tests::updates_env_variable stdout ----
thread 'env::environment::tests::updates_env_variable' panicked at 'assertion failed: `(left == right)`
  left: `Some(Value { value: Row(Dictionary { entries: {"USER": Value { value: Primitive(String("NUNO")), tag: Tag { anchor: None, span: Span { start: 0, end: 0 } } }} }), tag: Tag { anchor: None, span: Span { start: 0, end: 0 } } })`,
 right: `Some(Value { value: Row(Dictionary { entries: {"USER": Value { value: Primitive(String("NUNO")), tag: Tag { anchor: None, span: Span { start: 0, end: 0 } } }, "SHELL": Value { value: Primitive(String("/usr/bin/you_already_made_the_nu_choice")), tag: Tag { anchor: None, span: Span { start: 0, end: 0 } } }} }), tag: Tag { anchor: None, span: Span { start: 0, end: 0 } } })`', src/env/environment.rs:213:13


failures:
    env::environment::tests::does_not_update_env_variable_if_it_exists
    env::environment::tests::updates_env_variable
    env::environment::tests::updates_path_variable

test result: FAILED. 50 passed; 3 failed; 0 ignored; 0 measured; 0 filtered out

error: test failed, to rerun pass '--lib'
builder for '/nix/store/qz76mq95bynhfd4r407a19i8gj1dhny4-nushell-0.9.0.drv' failed with exit code 101
error: build of '/nix/store/qz76mq95bynhfd4r407a19i8gj1dhny4-nushell-0.9.0.drv' failed
```
