From: "whispersofthedawn" <whispersofthedawn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/11] zig_0_14: drop (with dependents)
Date: Mon, 14 Dec 2026 19:41:02 +0000
Message-ID: <602442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602442
X-GitHub-Login: whispersofthedawn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214194102.ZdeLDx6KiztIzxxBDVSBjoRK-Wc5Ck05u4w_xZzb3BA@z>

zig 0.14 is fairly old, and more importantly, depends on llvm 19, which is planned to be removed from nixpkgs in advance of the 27.05 release as a matter of sustainability. there are not *too* many remaining dependents of zig 0.14 left in nixpkgs, but there are a few. these packages all need to be migrated off of zig 0.14 or dropped. dropping these packages is sad, but keeping up with new versions is unfortunately table stakes for a pre-1.0 / rather unstable language.

the following packages currently depend on zig 0.14. we have tried to migrate all of them to newer versions and were unable to do so. we are, however, not experts in zig and may have missed something or another. some of these packages have updates to newer versions available in prs but are not in the main repository, but we did not upgrade those.
- blackshades: @McSinyx
- bold: @DimitarNestorov - https://github.com/NixOS/nixpkgs/pull/604323
- bork: @jonhermansen
- dt: @booniepepper
- glsl_analyzer: @wr7
- lsr: #602429
- mepo: @sikmir @McSinyx @laalsaas
- outfieldr: @Hasnep
- river-ulitile: @debling

in some weeks, we intend to undraft this pr and drop all of the remaining dependents of zig 0.14 that have not upgraded by that point. if you maintain one of these packages, please see if you can migrate it to a newer version and pr that separately. we're happy to review any such prs; feel free to review request us.

cc @RossComputerGuy 

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [ ] x86_64-linux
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
GitHub: https://github.com/NixOS/nixpkgs/pull/602442
base-commit: 1e0020c27c81ee6287c21b759e38bc7bdab3e98b
