From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] subtitles-rs: init at 20180611
Date: Thu, 08 Nov 2018 15:56:51 +0000
Message-ID: <48139.c437047366@nixpkgs.nixlore.dev>
In-Reply-To: <48139@nixpkgs.nixlore.dev>
References: <48139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48139#issuecomment-437047366
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to package the release given at http://github.com/emk/subtitles-rs/issues/46

```
  version = "substudy_v0.4.5";

  src = fetchFromGitHub {
    owner = "emk";
    repo = "subtitles-rs";
    rev = version;
    sha256 = "0q79q7irn7ac206s5ysla65g4dq0na0arj82jrip9qb155mww7vz";
  };
```
which ended up with
```

unpacking source archive /nix/store/jf562xpnwxsx3bm4hbdavllid2v0n97p-subtitles-rs-vendor
patching sources
configuring
building
Running cargo build --release
error: no matching version `= 0.3.8` found for package `log`
location searched: registry `https://github.com/rust-lang/crates.io-index`
versions found: 0.4.0, 0.3.9
required by package `substudy-backend v0.1.0 (file:///build/source/backend)`
note: keeping build directory '/tmp/nix-build-subtitles-rs.drv-1'
builder for '/nix/store/f7s47pa6nmmcldzb1z6cfp7h97ziig56-subtitles-rs.drv' failed with exit code 101
error: build of '/nix/store/f7s47pa6nmmcldzb1z6cfp7h97ziig56-subtitles-rs.drv' failed

```
Then I enabled the tests

```
running 5 tests
test file_path_checks_validity ... ok
test html::display_produces_canonical_string ... ok
test html::parse_valid_html_fragments ... ok
test html::error_on_invalid_html_fragments ... ok
test parse_metadata ... ok

test result: ok. 5 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out

     Running target/debug/deps/cli_test_dir-d4c5577aca0a75b3

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out

     Running target/debug/deps/common_failures-b08bd1639fd8bda5

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out

     Running target/debug/deps/opusraw2txt-bcb7ef4b434e6d08

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out

     Running target/debug/deps/opusraw2txt-72556968f130f9f8

running 2 tests
test parse_large_file ... ignored
test parse_file ... ok

test result: ok. 1 passed; 0 failed; 1 ignored; 0 measured; 0 filtered out

     Running target/debug/deps/submodel-ca26d8664a0841c1

running 4 tests
test pair_frequency ... ok
test grapheme_frequency ... ok
test word_frequency ... ok
test write_model ... ok

test result: ok. 4 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out

     Running target/debug/deps/submodel-a329f3a14d407533

running 0 tests

test result: ok. 0 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out

     Running target/debug/deps/substudy-b4a2e54f0381c7cb

running 16 tests
test decode::test_smart_decode ... ok
test align::test_alignment ... ok
test merge::test::merge_long ... ok
test export::csv::test_episode_prefix ... ok
test merge::test::merge_one ... ok
test merge::test::merge_zero ... ok
test merge::test::merge_short ... ok
test srt::test::subtitle_file_from_path ... ok
test srt::test::subtitle_file_to_string ... ok
test srt::test::subtitle_to_string ... ok
test srt::test::zero_duration_subtitle ... ok
test time::test_timestamp ... ok
test video::test_stream_decode ... ok
test clean::test_clean_subtitle_file ... ok
test srt::test::detect_language ... ok
test align::test_combine_files ... ok

test result: ok. 16 passed; 0 failed; 0 ignored; 0 measured; 0 filtered out

     Running target/debug/deps/tests-06c00a0c7482236a

running 8 tests
test cmd_export_review ... FAILED
test cmd_export_csv ... FAILED
test cmd_list_tracks ... FAILED
test cmd_export_tracks ... FAILED
test show_help ... ok
test show_version ... ok
test cmd_clean ... ok
test cmd_combine ... ok

failures:

---- cmd_export_review stdout ----
thread 'cmd_export_review' panicked at 'assertion failed: output.status.success()', substudy/tests/tests.rs:99:5
note: Run with `RUST_BACKTRACE=1` for a backtrace.

---- cmd_export_csv stdout ----
thread 'cmd_export_csv' panicked at 'assertion failed: output.status.success()', substudy/tests/tests.rs:82:5

---- cmd_list_tracks stdout ----
thread 'cmd_list_tracks' panicked at 'assertion failed: output.status.success()', substudy/tests/tests.rs:129:5

---- cmd_export_tracks stdout ----
thread 'cmd_export_tracks' panicked at 'assertion failed: output.status.success()', substudy/tests/tests.rs:115:5


failures:
    cmd_export_csv
    cmd_export_review
    cmd_export_tracks
    cmd_list_tracks

test result: FAILED. 4 passed; 4 failed; 0 ignored; 0 measured; 0 filtered out
```
As I am not familiar with rust, I don't intend to fix these. If that's not acceptable, I can maintain this package locally.
