From: "bratfizyk" <bratfizyk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] haskellPackages: unbreak pcre-light, postgresql-simple-interval, one-time-password
Date: Thu, 31 Dec 2026 19:50:22 +0000
Message-ID: <609932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609932
X-GitHub-Login: bratfizyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231195022.h6PNFikETX1EVM7KH1bogS8lteTYDDngia2o9vtjt-c@z>

Three small Haskell fixes, all of which were blocking a `persistent`-based
application from building on current nixpkgs.

### `pcre-light`: 0.4.1.3 -> 0.5.0.0

`pcre-light` 0.4.1.3 links against PCRE1, which was dropped in
https://github.com/NixOS/nixpkgs/pull/578893 (tracking issue
https://github.com/NixOS/nixpkgs/issues/356387), so it was added to
`broken.yaml` in https://github.com/NixOS/nixpkgs/pull/581507.

Upstream released 0.5.0.0 on 2026-12-22, which ports the bindings to PCRE2:
https://hackage.haskell.org/package/pcre-light-0.5.0.0/changelog

- remove the `pcre-light` entry from `broken.yaml`
- pin the 0.5.0.0 source in an override, because it is newer than the Hackage
  snapshot pinned in `pkgs/data/misc/hackage` (2026-09-13); `revision` and
  `editedCabalFile` are cleared as 0.5.0.0 has no Hackage revision
- add `pkgs.pcre2` to `librarySystemDepends` (`use-pkg-config` still defaults to
  `False`, so the cabal file links `extra-libraries: pcre2-8` directly)
- build + check pass: the `unit` test suite reports 580 cases, 0 failures

`pcre-heavy` stays broken: 1.0.0.4 calls `pcre-light` internals
(`c_pcre_exec` in `Text.Regex.PCRE.Light.Base`) and needs an upstream port to
the PCRE2 bindings. I added an explicit entry to `broken.yaml` with that note
so it does not silently drop out of `transitive-broken.yaml` once `pcre-light`
builds again; `pcre-less` and `lens-regex-pcre` remain transitively broken
through it. `regex-pcre` also stays broken (it still needs PCRE1; the PCRE2
binding is a separate package, `regex-pcre2`).

### `postgresql-simple-interval`: `dontCheck`

Its test suite is an integration suite that connects to a live PostgreSQL
server on 127.0.0.1:5432, which obviously fails in the sandbox. This is what
currently keeps `persistent-postgresql` from building (it newly depends on
`postgresql-simple-interval`). It is unrelated to the pcre-light change, but
including it makes `persistent-postgresql` build again.

### `one-time-password`: `doJailbreak`

3.0.1.0's executable stanza requires `optparse-applicative >=0.15 && <0.19`,
which the package set (0.19.0.0) no longer satisfies, so the package fails at
configure time (`[Cabal-8010]`); it was in `broken.yaml` for exactly this
reason. `doJailbreak` and remove the broken entry. I'll address it separately
in the project's repo.

### Heads-up

`esqueleto`'s `testHaskellDepends` include `mysql-simple` -> `mysql` 0.2.1,
which no longer compiles with GHC 9.12 / Cabal 3.14 (`Setup.hs` uses the
removed `[String]` types for `includeDirs`/`extraLibDirs` in `BuildInfo`).
Now that `pcre-light` and `mysql-simple`'s dependency on it are no longer
broken, rebuilding `esqueleto` from source will hit that failure. Not addressed
here - a separate fix (patching `mysql`'s `Setup.hs` or marking it broken).

Refs https://github.com/NixOS/nixpkgs/issues/356387

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
  AI assistance was used to prepare this change (drafting the override, the
  regeneration and the build checks).
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test
[Nixpkgs Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/doc/release-notes
[NixOS Release Notes]: https://github.com/NixOS/nixpkgs/blob/master/nixos/doc/manual/release-notes

---
GitHub: https://github.com/NixOS/nixpkgs/pull/609932
base-commit: a67209830a416c7cac54ce3ce70ee71bf1a30675
