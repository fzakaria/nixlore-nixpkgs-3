From: "knightfemale" <knightfemale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustdesk-flutter: enable DRM capture on Linux, libdrmtap: init at 0.6.1
Date: Fri, 25 Dec 2026 14:02:52 +0000
Message-ID: <561724.c8068192067@nixpkgs.nixlore.dev>
In-Reply-To: <561724@nixpkgs.nixlore.dev>
References: <561724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/561724#issuecomment-8068192067
X-GitHub-Login: knightfemale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261225140252.k3n2D68TPQGrcK3dX-Q97s0ZORnNIHJ15dPwkkGKL3w@z>

Thanks for putting this together! I took a closer look and prepared a reference implementation based on your branch. I think the overall direction should shift a bit toward following upstream more closely — could you take a look and adjust your branch along these lines?

### Modify `rustdesk-flutter` directly instead of adding a variant package

Starting with RustDesk 1.5.4, upstream enables DRM capture by default in its Linux Flutter packages (deb, pacman, and the RPM CI flow) and bundles `libdrmtap.so` with them. `build.py` enables the `drm` / `drm-wake` features unless `--no-drm` is passed, and DRM capture itself stays opt-in at runtime through `allow-drm-capture` (off by default), rather than being a separate build flavor. RustDesk 1.5.5 also pins `libdrmtap` v0.6.1.

So adding a separate `rustdesk-flutter-unattended-wayland` package duplicates the same application and desktop entry, and it has already drifted from upstream (it still points at `libdrmtap` 0.5.8). Nixpkgs also generally asks us to avoid introducing new `overrideAttrs` wrappers in situations like this. I'd suggest enabling DRM on the main `rustdesk-flutter` package and dropping the variant package instead.

### `libdrmtap` changes

- Make `libdrmtap` a self-contained package with its own `version`, `rev`, and `hash` instead of inheriting them from `rustdesk-flutter.passthru.libdrmtapSource`. Once `rustdesk-flutter` depends on `libdrmtap`, inheriting that way would create a circular dependency — and it also keeps the stale 0.5.8 pin. Upstream 1.5.5 uses v0.6.1 (`12600215d37ae66417a8dcef1e56c01ccf2933ac`). While 0.5.8 may pass the runtime ABI gate, it is missing the 0.6 multi-plane packet support and fixes.
- Keep `-Dhelper=disabled` / `-Degl=true`, keep the static library in its own output, and run the unit suite with `doCheck`.
- One Nix-specific detail: the `abi_symbols` unit test runs `tools/check-abi-symbols.sh`, which starts with `#!/usr/bin/env bash`. The build sandbox doesn't have `/usr/bin/env`, so the test fails with an odd `FileNotFoundError`. Adding `patchShebangs tools/check-abi-symbols.sh` to `postPatch` fixes it; I verified all 16 unit tests pass with that.
- Small cleanup: the `name` attribute on `fetchFromGitHub` isn't needed. Removing it still evaluates fine (the source just uses the default `source` name and stdenv unpacks it as the source root).

### `rustdesk-flutter` and patch changes

- Enable `drm` and `drm-wake` in `cargoBuildFeatures`, add `libdrmtap` and `libglvnd` as dependencies, and extend the wrapper environment (`LD_LIBRARY_PATH` and PATH tools) for the runtime helpers needed by the service.
- In `postPatch`, rewrite `/usr/lib/rustdesk/libdrmtap.so.0` in `libs/scrap/src/common/drmtap_dl.rs` to the Nix store path (`${lib.getLib libdrmtap}/lib/libdrmtap.so.0`). The root service loads the library by absolute path, so it should point at the packaged library rather than upstream's `/usr/lib/rustdesk` path.
- Move `reenter-wrapper.patch` into `rustdesk-flutter` and refresh it for 1.5.5 (the line numbers/context changed; `git apply --check` passes), and replace `@rustdesk-wrapper@` with `${placeholder "out"}/bin/rustdesk`. This keeps the elevated service re-entering through the wrapper so the wrapper's environment is used instead of launching the bare binary.
- Keep the `extended_text: 14.0.0` -> `15.0.2` substitution (and do it before `cd flutter`) to match the inherited lockfile.
- Add an `installCheckPhase` that checks `librustdesk.so` contains the Nix store path for `libdrmtap`, contains the `enable-drm-display-wake` marker, and does not contain `/usr/lib/rustdesk/libdrmtap.so.0`; adding `passthru.tests.version` is also nice.

### Reference commit and branch cleanup

Here is the reference commit on my fork, based on your branch:

https://github.com/knightfemale/nixpkgs/commit/0b45c00f327ee5f53b77c68ea0f01171a4f6b7c5

Please treat it as a reference rather than adding it as an extra commit on top of your branch. Please rebase/squash your branch into either one commit, or two logical commits (one for `libdrmtap`, one for `rustdesk-flutter`).

The PR title should be:

`rustdesk-flutter: enable DRM capture on Linux, libdrmtap: init at 0.6.1`

A few other things worth updating:

- The PR description still refers to the old 1.5.0 / `libdrmtap` 0.5.8 state, and the `nixpkgs-review` results there are from an old October commit. After rebasing, could you rerun `nixpkgs-review` on the new head and refresh the description and results?
- Since `allow-drm-capture` defaults to off (users can turn it on in settings or with `RUSTDESK_DRM_CAPTURE=Y`, while display wake defaults to on), it would be good to mention that in the PR description/comments so nobody assumes DRM capture turns on automatically. I'll handle the DRM enablement side in the related `programs.rustdesk` module PR [#598289](https://github.com/NixOS/nixpkgs/pull/598289) once this PR is merged — that PR is currently marked as draft.
- If you'd like to be listed as a maintainer for these packages, you can add yourself to `rustdesk-flutter`'s `meta.maintainers`.

Once you've confirmed everything looks good, I'm happy to help ask the appropriate committer to take a look. Thanks!
