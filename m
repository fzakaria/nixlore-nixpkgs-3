From: "J4MMlE" <J4MMlE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glab-tui: 0.9.1 -> 0.10.0
Date: Fri, 18 Dec 2026 12:04:40 +0000
Message-ID: <598174.rc4977130348@nixpkgs.nixlore.dev>
In-Reply-To: <598174.rc4976797746@nixpkgs.nixlore.dev>
References: <598174@nixpkgs.nixlore.dev> <598174.rc4976797746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598174#discussion_r4977130348
X-GitHub-Login: J4MMlE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218120440.fDB1zngrR4RiA700GW5YKKZKm-IOPq0GSZPvuIPzL4E@z>

> diff --git a/pkgs/by-name/gl/glab-tui/package.nix b/pkgs/by-name/gl/glab-tui/package.nix
> @@ -54,6 +59,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
> [...]
> +    "--skip=backend::gh::tests::local_pr_diff_fetches_missing_commits_without_touching_the_clone"
> +    "--skip=backend::logged_command::tests::rerun_of_a_failing_call_reports_its_stderr"
> +    "--skip=backend::logged_command::tests::rerun_of_a_large_output_keeps_the_logged_prefix_and_marks_it_truncated"
> +    "--skip=backend::logged_command::tests::rerun_replays_arguments_and_stdin_and_records_the_output"
> +    "--skip=handlers::overlays::selector::tests::switching_repository_marks_cached_branches_and_environments_restored"
> +    "--skip=handlers::overlays::selector::tests::switching_repository_onto_a_cached_branches_tab_shows_it_without_loading"
> +    "--skip=utils::cache::tests::test_get_available_groups_derives_from_cache_repos"
>    ];

Created upstream PR which is the right place to fix these instead of patching here. When it lands, the patching, skipping could be removed alltogether: https://github.com/rcieri/glab-tui/pull/952
