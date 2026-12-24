From: "brenoslivio" <brenoslivio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] webin-cli: init at 11.0.0
Date: Thu, 24 Dec 2026 06:15:43 +0000
Message-ID: <606796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606796
X-GitHub-Login: brenoslivio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224061543.DY2k--_dMCAHkl3OgVOtaBgWEH0fADVSqTb4lrdi-0I@z>

Adds [Webin-CLI](https://github.com/enasequence/webin-cli), the official command-line tool developed by EMBL-EBI for validating and submitting biological sequence data and associated metadata to the European Nucleotide Archive (ENA).

The package uses the official JAR distributed through GitHub releases. The [upstream Gradle build](https://github.com/enasequence/webin-cli/blob/11.0.0/build.gradle#L13-L43) is configured to authenticate against EMBL-EBI's GitLab Maven registry using a private token (`gitlab_private_token`) and declares several dependencies using dynamic versions, complicating reproducible source builds.

Similar JAR packaging approaches have been adopted in #435928 and #501143.

The packaged executable was tested using 100 previously archived metagenome-assembled genomes (MAGs) from two public studies. All 100 assemblies were successfully validated, uploaded and accepted by the ENA test submission service.

Basic functionality can be tested without ENA credentials:

```bash
nix-build -A webin-cli
./result/bin/webin-cli -version
./result/bin/webin-cli -help
```

The Logback initialisation warnings are also present when running the upstream JAR directly.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [x] Basic functionality of all binary files, usually in `./result/bin/`.
  - [x] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
  - [x] Installation-time version check using `versionCheckHook`.
  - [x] Tested `nix-update-script` by updating from 10.0.0 to 11.0.0.
  - [x] End-to-end testing using the ENA test submission service.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/606796
base-commit: f2a5a67846016ffb87b619914380a25984a20b2a
