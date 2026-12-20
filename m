From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/test-driver/options-doc-regression: make test less expensive
Date: Sun, 20 Dec 2026 14:21:51 +0000
Message-ID: <605077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605077
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220142151.-z89PnrVbYQoUHSP8uX_hs5UsvyPY5e0KLqwY_WirgY@z>

Building `nixosTests.nixos-test-driver.options-doc-regression` on this
commit's parent would greet you with

    these 1741 paths will be fetched (11803.01 MiB download, 42553.70 MiB unpacked):

Having a 500GB SSD only, this is super annoying when testing test-driver
changes.

This can be fixed easily by removing all store references from $toplevel. Thus,
the output-path doesn't depend on the full build-closure of the NixOS
system we evaluate.

The purpose of this test is to only make sure that the
derivation evaluates, so echoing $toplevel, stripped of all references,
is equivalent.

The commit introducing this[1] claimed this fixes an eval-error on
`pythonTestDriverPackage` not having a defaultText. And in fact,
commenting this part out with

    diff --git a/nixos/lib/testing/driver.nix b/nixos/lib/testing/driver.nix
    index 2cdbb72..d3c9ab57db8e 100644
    --- a/nixos/lib/testing/driver.nix
    +++ b/nixos/lib/testing/driver.nix
    @@ -126,7 +126,7 @@ in
           description = "Package containing the python NixOS test driver implementation";
           type = types.package;
           default = hostPkgs.nixos-test-driver;
    -      defaultText = literalExpression "hostPkgs.nixos-test-driver";
    +      #defaultText = literalExpression "hostPkgs.nixos-test-driver";
           readOnly = true;
         };

Makes the test fail to evaluate with

    error: The option `hostPkgs' was accessed but has no value defined. Try setting the option.

[1] 8e5d6f4

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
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
GitHub: https://github.com/NixOS/nixpkgs/pull/605077
base-commit: 918ee7d2f8023e19879007c87076447246d70d5c
