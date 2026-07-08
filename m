From: "shr3yas-k" <shr3yas-k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] minion: fix JavaFX NoClassDefFoundError on launch
Date: Wed, 08 Jul 2026 11:44:59 +0000
Message-ID: <539572@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539572
X-GitHub-Login: shr3yas-k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260708114459.knUO9yhmUr8AOuoKsHe5uCG7IQrDEQScCHuvbyHx0uY@z>

### Summary

Resolves `minion` crashing with:
```
Error: Could not find or load main class gg.minion.Minion. 
Caused by: java.lang.NoClassDefFoundError: javafx/application/Application
```

Closes #538978

#### Changes made:
- Added a `Launcher.java` wrapper class to bypass the JavaFX entrypoint restriction for classes extending `javafx.application.Application`, which throws `JavaFX runtime components are missing` when executed directly. ([reference](https://www.reddit.com/r/JavaFX/comments/k7aa9q/javafx_error_error_javafx_runtime_components_are/)).
- Incorporated fixes discussed in #537798.
- Passed JavaFX modules via `-cp` instead of `--module-path`.
- Moved `makeWrapper` into `preFixup` so `wrapGAppsHook3` populates `gappsWrapperArgs` before wrapper generation, fixing `"GLib-GIO-ERROR: No GSettings schemas are installed on the system"` ([reference](https://ryantm.github.io/nixpkgs/languages-frameworks/gnome/)). 
- Added native JavaFX libraries to `java.library.path` to fix `Graphics Device initialization failed` errors.

---

## Things done

- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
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
GitHub: https://github.com/NixOS/nixpkgs/pull/539572
base-commit: 7c1b4fee2792a11cb6eef032c84fc7e96ff8410d
