From: "ZeikoFr" <ZeikoFr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] purple-ssh: init at 3.35.0
Date: Fri, 13 Nov 2026 12:14:27 +0000
Message-ID: <587566.r5890786869@nixpkgs.nixlore.dev>
In-Reply-To: <587566@nixpkgs.nixlore.dev>
References: <587566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587566#pullrequestreview-5890786869
X-GitHub-Login: ZeikoFr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261113121427.vhyo-MwYuyI5sG8p3x5wseUj1MkB9WeLOOGg1kU17OQ@z>

Changes requested.

Thanks for the package! Reviewed: naming, version, source, meta, dependencies; built and ran on x86_64-linux. Looks good apart from the points below; only 1 is blocking.

1. **issue (blocking):** upstream doesn't disable the tests: `ci.yml` and `release.yml` run `cargo test --locked`. With `openssh` and `writableTmpDirAsHomeHook` in `nativeCheckInputs`, about 7,300 tests pass in the sandbox and only 2 fail, for environment reasons. The [Rust docs](https://nixos.org/manual/nixpkgs/unstable/#disabling-package-tests) ask to skip the failing subset with a comment rather than disable everything:
   ```nix
   nativeCheckInputs = [
     openssh
     writableTmpDirAsHomeHook
   ];

   checkFlags = [
     # Assumes /bin/sh is not bash: in the sandbox, bash prefixes the wrapped
     # run's error with "line 0:", so it differs from the plain run.
     "--skip=snippet::tests::test_wrap_interactive_runs_plainly_on_other_login_shells"
     # Hardcodes PATH=/usr/bin:/bin:/usr/local/bin and expects ssh there
     "--skip=a_host_ssh_reports_as_direct_is_answered_on_a_prompt_it_cannot_place"
   ];
   ```
2. **suggestion:** guard completion generation for cross builds, as in `doc/hooks/installShellFiles.section.md`:
   `postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''`

3. **nit:** `tag = "v${finalAttrs.version}";` instead of `rev` (fetchers chapter).

4. **nit:** `doInstallCheck = true;` + `nativeInstallCheckInputs = [ versionCheckHook ];` works (`purple --version`).

---
Review drafted with Claude (claude-opus-5-5) from a local build and test run; I read and checked it before posting.
