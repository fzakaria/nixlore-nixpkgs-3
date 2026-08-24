From: "repparw" <repparw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] t3code: bake T3 Connect public identifiers into the web client
Date: Mon, 24 Aug 2026 02:05:22 +0000
Message-ID: <555921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/555921
X-GitHub-Login: repparw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260824020522.JZNXF1PT9PguCgJTVeJEx8bVRld92qX9z9AdOZWoysM@z>

The bundled T3 Connect cloud UI (sign-in, relay discovery, environment picker) renders nothing in the packaged client because its configuration is compiled empty. The web client gates every cloud feature on build-time constants (`import.meta.env.VITE_CLERK_PUBLISHABLE_KEY`, `VITE_CLERK_JWT_TEMPLATE`, `VITE_T3CODE_RELAY_URL`), which the monorepo env loader projects from the canonical `T3CODE_*` names found in repo-root `.env`. Runtime environment variables cannot fix this for a packaged browser bundle — the gating happens at build time.

This PR sets the four public identifiers (Clerk publishable key, JWT template name, CLI OAuth client ID, relay URL) as build-time `env` so the derivation matches official upstream release builds. These values are published upstream in [`.env.example`](https://github.com/pingdotgg/t3code/blob/v0.0.33/.env.example), which describes them as "the same public identifiers baked into official release builds, not secrets"; see also [`docs/internals/t3-connect.md`](https://github.com/pingdotgg/t3code/blob/v0.0.33/docs/internals/t3-connect.md).

cc @iamanaws @qweered

Note for reviewers: #555814 touches the same file; this is a 12-line additive change and trivially rebasable if that merges first.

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

---

Addendum to "Tested basic functionality": built `t3code.unwrapped` with this change and verified the resulting store output contains the identifiers where they matter:

- `apps/server/dist/client/assets/index-*.js` contains the publishable key, `t3-relay`, and `relay.t3.codes` (client gating now passes)
- `apps/server/dist/bin.mjs` contains the publishable key and OAuth client ID

One known limitation: sign-in from non-`app.t3.codes` origins goes through Clerk components; if the production Clerk instance restricts allowed origins, that flow could still fail. Upstream ships the same bundle in its desktop releases, so parity with official builds remains the correct target.


---

The Linux wrapper also advertises `x-scheme-handler/t3code` on the packaged desktop entry and points upstream's launcher override (`T3CODE_DESKTOP_LAUNCHER_PATH`, pingdotgg/t3code#8668) at the wrapper, so a handler-launched instance keeps the runtime `PATH`. The app still skips its own `xdg-mime default` registration while `app.isPackaged` is false, so making T3 Code the default handler for the scheme is left to user configuration (`xdg.mimeApps.defaultApplications`).


Rebased onto current `master` with the 0.1.17 packaging (#589125). That packaging already registers the `t3code://` scheme handler and sets `T3CODE_DESKTOP_LAUNCHER_PATH`, so this branch now adds only the build-time public identifiers (`cp .env.example .env` in `postPatch`) and the `desktop-file-utils`/`xdg-utils` PATH prefix in the wrapper. The five previous commits were squashed into one. Verified on x86_64-linux by building `t3code.unwrapped` and confirming the identifiers are present in the built web client assets, and by building the wrapped `t3code` package.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/555921
base-commit: c6e440bd1c1627d9da21ba14cbde49e85dab05c6
