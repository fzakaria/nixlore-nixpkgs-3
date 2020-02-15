From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tree-sitter: 0.15.7 -> 0.16.4
Date: Sat, 15 Feb 2020 05:41:10 +0000
Message-ID: <80163.rc379747122@nixpkgs.nixlore.dev>
In-Reply-To: <80163.patch.9131efe52d72@nixpkgs.nixlore.dev>
References: <80163@nixpkgs.nixlore.dev> <80163.patch.9131efe52d72@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80163#discussion_r379747122
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/tree-sitter/default.nix b/pkgs/development/tools/parsing/tree-sitter/default.nix
> @@ -58,32 +38,34 @@ let
> [...]
> +  # JS dependencies for installation.
> +  preBuild = ''
> +    HOME=/tmp
> +    bash ./script/build-wasm --debug
> +  '';
> +
> +  # test result: FAILED. 120 passed; 13 failed; 0 ignored; 0 measured; 0 filtered out
> +  doCheck = false;

It's somewhat flaky (on master as well).  Every run has a different number of failures; here's my best run so far:

```
failures:
    tests::corpus_test::test_feature_corpus_files
    tests::corpus_test::test_real_language_corpus_files
    tests::parser_test::test_parsing_with_timeout_and_no_completion
    tests::query_test::test_query_captures_with_duplicates
    tests::query_test::test_query_matches_in_language_with_simple_aliases

test result: FAILED. 128 passed; 5 failed; 0 ignored; 0 measured; 0 filtered out
```
