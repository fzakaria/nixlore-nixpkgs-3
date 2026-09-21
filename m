From: "imcvampire" <imcvampire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] bash: disable CoreFoundation in bundled gettext on darwin
Date: Mon, 21 Sep 2026 11:38:15 +0000
Message-ID: <565511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/565511
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260921113815.xPzc1jm74eNSbOlBsKjukebQ6vQwlc-CwKi1sUKXT3Q@z>

On Darwin, bash links CoreFoundation via the bundled gettext, whose
`libintl_setlocale` calls `CFLocaleCopyPreferredLanguages`. CoreFoundation is
not fork-safe, so a `VAR=value cmd` temporary assignment evaluated in a
forked-but-not-exec'd subshell re-enters `setlocale()` on teardown and faults
inside CFPreferences:

    libsystem_trace  _os_log_preferences_refresh   <- SIGSEGV
    CoreFoundation   _CFPreferencesCopyAppValueWithContainerAndConfiguration
    CoreFoundation   CFLocaleCopyPreferredLanguages
    bash             libintl_setlocale
    bash             reset_locale_vars
    bash             sv_locale
    bash             dispose_temporary_env

stdenv's `isELF`/`isMachO`/`isScript` do exactly that (`LANG=C read ...`, added
in ab4295ea0fac to fix #431934), and fixup hooks call them from `find | while`
loops — so Darwin builds segfault at random. Seen on macOS 26 (26A428) in
`wrapQtAppsHook`.

Reproducer, no Nix required:

    LOOP='find /usr/bin -maxdepth 1 -type f -print0 | head -c 4000 | while IFS= read -r -d "" f; do LANG=C read -r -n 4 -u 3 m 3<"$f" 2>/dev/null; done'
    for i in $(seq 1 60); do env -i HOME=/homeless-shelter PATH=/usr/bin:/bin bash -c "$LOOP"; done 2>&1 | grep -c "Segmentation fault"

* `bash-5.3p15` from master: 15/60 crashes
* with this patch: 0/60

`--disable-nls` drops bash's only CoreFoundation imports
(`CFLocaleCopyPreferredLanguages`, `CFPreferencesCopyAppValue`, `CFArray*`,
`CFString*`); `otool -L` confirms the framework is gone. musl already passes
this flag in the same expression. No test impact: `run-intl` is already in
`disabled_checks`, and the suite is `broken` on Darwin.

This is arguably an Apple bug — CoreFoundation should abort post-fork with a
diagnostic rather than segfault — but there is no safe way to call CF from a
forked subshell, so bash should not be linking it.

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
- [x] Tested basic functionality of all binary files, usually in `./result/bin/`.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.
- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].

[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/565511
base-commit: f930bb533c68dbd9c4b31b4d783362d0eac02317
