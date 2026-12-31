From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] dep-scan: 6.3.2 -> 7.0.0
Date: Thu, 31 Dec 2026 13:54:08 +0000
Message-ID: <609696.rc5109696372@nixpkgs.nixlore.dev>
In-Reply-To: <609696.patch.f0ad7b4abf75@nixpkgs.nixlore.dev>
References: <609696@nixpkgs.nixlore.dev> <609696.patch.f0ad7b4abf75@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609696#discussion_r5109696372
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/de/dep-scan/package.nix b/pkgs/by-name/de/dep-scan/package.nix
> @@ -45,32 +60,71 @@ python3Packages.buildPythonApplication (finalAttrs: {
> [...]
> +    "test_why_states_blints_memory_safety_facts_for_a_binary"
> +    "test_blintdb_status_reads_the_path_without_importing_blint"
> +    # Expects a .git checkout of the source repository
> +    "test_every_fixture_is_checked_out_without_line_ending_conversion"
> +    "test_every_command_of_a_guide_runs_and_says_what_the_page_quotes"
> +    "test_a_block_that_changes_the_repository_fails_even_when_the_text_hides_it"
> +    # Requires cdx-audit with --offline/--private-namespace/--time-budget-minutes; nixpkgs ships cdxgen 13.7.0 without cdx-audit
> +    "test_the_three_values_stay_out_of_the_scan_directory"

For all of these I have a folloup pr #609763 which depends on other prs, to avoid blocking this pr I have split it up and stacked on top of this pr.

So in short this pr can be indvidually reviewed and merged without any blockers.
