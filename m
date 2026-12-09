From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] maintainers/nix-prefetch-git/common-updater-scripts: escape values going into sed scripts
Date: Wed, 09 Dec 2026 14:15:30 +0000
Message-ID: <599855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599855
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209141530.ZyhUCGOVsJEYjUOjvk-FzlVcMit43VlnD-4cDhnWIFY@z>

This is not always trusted and safe values for sed scripts.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 599855`
Commit: `03505e2b78fd02f17a2b159628d24d5047b04fdf`

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- tests.fetchFromBitbucket.withEncodedWhitespaceGit

  ✅ 90 packages built:

- bundix
- cabal2nix
- common-updater-scripts
- crate2nix
- crystal2nix
- dub-to-nix
- git-unroll
- haskellPackages.cli-nix
- haskellPackages.nix-thunk
- haskellPackages.nvfetcher
- haskellPackages.update-nix-fetchgit
- lixPackageSets.git.nix-update
- lixPackageSets.latest.nix-update (lixPackageSets.lix_2_95.nix-update, lixPackageSets.stable.nix-update)
- lixPackageSets.lix_2_96.nix-update
- lon
- luarocks-packages-updater
- mdbook-graphviz
- nim_lk
- nix-prefetch-git
- nix-prefetch-scripts
- nix-update
- nix-update-source
- nixtamal
- npins
- nvfetcher
- prefetch-swiftpm-deps (swiftPackages.prefetch-swiftpm-deps)
- prefetch-yarn-deps
- prowlarr
- python313Packages.nixpkgs-updaters-library
- python314Packages.nixpkgs-updaters-library
- radarr
- sonarr
- tests.fetchFromGitHub.describe-tag
- tests.fetchFromGitHub.fetchTags
- tests.fetchFromGitHub.leave-git
- tests.fetchFromGitHub.overrideAttrs-owner-fetchgit
- tests.fetchFromGitHub.rootDir
- tests.fetchFromGitHub.sparseCheckout
- tests.fetchFromGitHub.sparseCheckoutNonConeMode
- tests.fetchFromGitHub.submodule-deep
- tests.fetchFromGitHub.submodule-leave-git
- tests.fetchFromGitHub.submodule-leave-git-deep
- tests.fetchFromGitHub.submodule-simple
- tests.fetchFromHuggingFace.rootDir
- tests.fetchFromHuggingFace.simple
- tests.fetchRepoProject.manifest-demo-by-rev
- tests.fetchRepoProject.sel4test-by-tag
- tests.fetchRepoProject.sel4test-manifestName
- tests.fetchgit.cached-prefetch-avoids-fetch
- tests.fetchgit.collect-rev
- tests.fetchgit.deep-describe-tag
- tests.fetchgit.describe-tag
- tests.fetchgit.describe-tag-and-parent-rev
- tests.fetchgit.describe-tag-from-rev
- tests.fetchgit.dumb-http-signed-tag
- tests.fetchgit.fetchTags
- tests.fetchgit.leave-git
- tests.fetchgit.parent-rev
- tests.fetchgit.parent-rev-nogit
- tests.fetchgit.prefetch-git-no-add-path
- tests.fetchgit.rootDir
- tests.fetchgit.simple
- tests.fetchgit.simple-deep
- tests.fetchgit.simple-deep-nogit
- tests.fetchgit.simple-deep-tag
- tests.fetchgit.simple-deep-tag-nogit
- tests.fetchgit.simple-tag
- tests.fetchgit.sparseCheckout
- tests.fetchgit.sparseCheckoutNonConeMode
- tests.fetchgit.submodule-deep
- tests.fetchgit.submodule-leave-git
- tests.fetchgit.submodule-leave-git-deep
- tests.fetchgit.submodule-revision-count
- tests.fetchgit.submodule-simple
- tests.fetchgit.withGitConfig
- tests.fetchurl.header
- tests.haskell.cabalSdist.assumptionLocalHasDirectReference
- tests.haskell.cabalSdist.localHasNoDirectReference
- tests.pnpm.pnpm-fixup-state-db
- tests.pnpm.pnpm-workspaces.legacy
- tests.pnpm.pnpm-workspaces.structured
- tests.pnpm.pnpm_11_v4
- tests.pnpm.pnpm_12_v4
- tests.pnpm.pnpm_12_v5
- tests.pnpm.pnpm_12_v5_gvs
- tests.prefer-remote-fetch.fetchgit
- tests.testers.runCommand.bork
- update-nix-fetchgit
- update-python-libraries
- vimPluginsUpdater

---

tests.fetchFromBitbucket.withEncodedWhitespaceGit
<pre>exporting https://bitbucket.org/tetov/fetchbitbucket_tester.git (rev refs/tags/tag%20with%20encoded%20spaces) into /nix/store/f7ms7bq517ls7ic3rhkj9kv4wjs520z7-withWhitespaceGit-salted-y58x5kv71y7n
Initialized empty Git repository in /nix/store/f7ms7bq517ls7ic3rhkj9kv4wjs520z7-withWhitespaceGit-salted-y58x5kv71y7n/.git/
remote: This workspace and its contents have been deactivated due to inactivity. Contact your workspace admin to reactivate it and avoid permanent deletion.
fatal: unable to access &#x27;https://bitbucket.org/tetov/fetchbitbucket_tester.git/&#x27;: The requested URL returned error: 403
remote: This workspace and its contents have been deactivated due to inactivity. Contact your workspace admin to reactivate it and avoid permanent deletion.
fatal: unable to access &#x27;https://bitbucket.org/tetov/fetchbitbucket_tester.git/&#x27;: The requested URL returned error: 403
remote: This workspace and its contents have been deactivated due to inactivity. Contact your workspace admin to reactivate it and avoid permanent deletion.
fatal: unable to access &#x27;https://bitbucket.org/tetov/fetchbitbucket_tester.git/&#x27;: The requested URL returned error: 403
ERROR: `git fetch&#x27; failed.
This might be due to the dumb transfer protocol not supporting shallow fetch or no-tag cloning. Trying with `--tags&#x27; and without `--depth=1&#x27;...
remote: This workspace and its contents have been deactivated due to inactivity. Contact your workspace admin to reactivate it and avoid permanent deletion.
fatal: unable to access &#x27;https://bitbucket.org/tetov/fetchbitbucket_tester.git/&#x27;: The requested URL returned error: 403
Unable to checkout refs/tags/tag%20with%20encoded%20spaces from https://bitbucket.org/tetov/fetchbitbucket_tester.git.</pre>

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
GitHub: https://github.com/NixOS/nixpkgs/pull/599855
base-commit: 89dc787edbf0f8e795e6863e04c7d598e613ff3a
