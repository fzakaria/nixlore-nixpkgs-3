From: "yzhou216" <yzhou216@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] cc-switch-cli: 5.11.3 -> 5.13.0 and fix darwin tests
Date: Fri, 11 Dec 2026 23:51:47 +0000
Message-ID: <598884.rc4895445543@nixpkgs.nixlore.dev>
In-Reply-To: <598884.rc4884456611@nixpkgs.nixlore.dev>
References: <598884@nixpkgs.nixlore.dev> <598884.rc4884456611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598884#discussion_r4895445543
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211235147.K05Qjk-bQnmZLFkALlB0UVhdrR5qywdSm9FjaQQzGOw@z>

> diff --git a/pkgs/by-name/cc/cc-switch-cli/package.nix b/pkgs/by-name/cc/cc-switch-cli/package.nix
> @@ -84,14 +96,27 @@ rustPlatform.buildRustPackage (finalAttrs: {
>  
>      # flaky: concurrency bug depends on the builder cores
>      "--skip=parser_results_are_delivered_in_completion_order"
> +  ]
> +  ++ lib.optionals stdenv.hostPlatform.isDarwin [

Upstream PRs for the darwin failures:

- https://github.com/SaladDay/cc-switch-cli/pull/632 fixes `init_rejects_unsafe_config_dir`.  It fails on any macOS, not only in the sandbox: `/tmp` is a symlink, so `validate_config_dir` returns the symlink error before the system directory check.
- https://github.com/SaladDay/cc-switch-cli/pull/631 fixes `a_publish_that_fails_midway_keeps_its_staged_file_and_rolls_forward_later` and `a_publish_that_fails_on_the_first_file_changes_nothing`.  The test helper calls `chflags(2)` through `libc` instead of running `/usr/bin/chflags`.

The hash of the SaladDay/cc-switch-cli#611 patch does not match; fetching it gives `sha256-izmIyb0nlP6V6+t7rwyJ1k4cn5fFujXhP9ArUgK/Nv0=`.

Patches for the two PRs:

```nix
    (fetchpatch2 {
      # https://github.com/SaladDay/cc-switch-cli/pull/632
      name = "cc-switch-cli-report-macos-symlinked-system-dirs.patch";
      url = "https://github.com/SaladDay/cc-switch-cli/commit/cffefd063bbf2e91edb72fef4ac88dd2cbca6edd.patch?full_index=1";
      relative = "src-tauri";
      hash = "sha256-rL3uzSbQOLOYt00JZSkr2NUyqF38XRKFCeb2DZXRuaI=";
    })
    (fetchpatch2 {
      # https://github.com/SaladDay/cc-switch-cli/pull/631
      name = "cc-switch-cli-set-immutable-flag-with-chflags.patch";
      url = "https://github.com/SaladDay/cc-switch-cli/commit/a143fb1a949786f77826e888534cf287f08bad51.patch?full_index=1";
      relative = "src-tauri";
      hash = "sha256-46FooC7A50RN9Q8RgtVlc0/KPHbhgif72j5ISbVvLhg=";
    })
```
