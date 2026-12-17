From: "kyle-bookbub" <kyle-bookbub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] opensearch: 3.5.0 -> 3.10.1
Date: Thu, 17 Dec 2026 16:28:47 +0000
Message-ID: <603831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603831
X-GitHub-Login: kyle-bookbub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217162847.CjvO_BbinpYynGOlpN2_So1NGJOnXa7xEc16zIfCG6I@z>

Catch up on opensearch upgrades that got neglected. Supercedes [#405763](https://github.com/NixOS/nixpkgs/pull/405763) which has been inactive.

Breaking: upgrades to using jdk25_headless instead of jre_headless as that is lagging behind (21.x currently) and upstream Opensearch bundles JDK 25. Consumers will need to adjust their override if they used `jre_headless`.

https://github.com/opensearch-project/opensearch-build/blob/main/release-notes/opensearch-release-notes-3.10.1.md

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
  - [x] aarch64-linux
  - [x] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [x] [Package tests] at `passthru.tests`.
  - [x] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- [Nixpkgs Release Notes]
  - [ ] Package update: when the change is major or breaking.
- [NixOS Release Notes]
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

---
GitHub: https://github.com/NixOS/nixpkgs/pull/603831
base-commit: 294bdf740d1e4c8bcdbbf354c798dbaff0b455da
