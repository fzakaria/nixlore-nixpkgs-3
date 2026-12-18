From: "J4MMlE" <J4MMlE@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] glab-tui: 0.9.1 -> 0.10.0
Date: Fri, 18 Dec 2026 11:33:02 +0000
Message-ID: <598174.rc4976797746@nixpkgs.nixlore.dev>
In-Reply-To: <598174.patch.b06517c9d3b0@nixpkgs.nixlore.dev>
References: <598174@nixpkgs.nixlore.dev> <598174.patch.b06517c9d3b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598174#discussion_r4976797746
X-GitHub-Login: J4MMlE
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218113302.uriW4oHIQh92oHzGZVdX00pk5fB0UVvXeULJ9nAh8QY@z>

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

As these comments already point out, there are some issues in the upstream mock scripts:
1. All mock scripts use `#!/bin/bash` instead of `#!/usr/bin/env bash` as their shebang
2. `gh` and `glab` are not executable

Instead of doing these skips i would suggest patching the mock scripts instead:
```suggestion
  postPatch = ''
     chmod +x tests/mocks/*
     patchShebangs tests/mocks
  '';
```

With this we could get rid of the whole test skipping. I successfully built the current nixpkgs derivation (`0.9.1`) with these overrides applied without skipping a single test:
```nix
glab-tui = prev.glab-tui.overrideAttrs (old: rec {
      version = "0.10.0";
      src = prev.fetchFromGitHub {
        owner = "rcieri";
        repo = "glab-tui";
        tag = "v${version}";
        hash = "sha256-9NwXVgQi2gNMac9qxcXg2bt1JXi83Xr6lHBUz5A5f7w=";
      };
      cargoHash = "sha256-r8L4i2ZHhaktPHVWE0VWWUNmzXJ2M7fOLwdAYJkKd5w=";

      nativeCheckInputs = (old.nativeCheckInputs or [ ]) ++ [ prev.git ];

      postPatch = (old.postPatch or "") + ''
        chmod +x tests/mocks/*
        patchShebangs tests/mocks
      '';

      checkFlags = [ ];
});
```
