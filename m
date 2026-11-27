From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] haskellPackages.{changelog-d,dconf2nix}: Propagate maintainers
Date: Fri, 27 Nov 2026 11:54:31 +0000
Message-ID: <594070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594070
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261127115431.6SMpKyOcgZu-LHlZQG6aGPIFEAZJB24buvLZNwxRAuY@z>

## Things done

Pass the haskellPackages.{changelog-d,dconf2nix} maintainer metadata on to their actually exposed attributes.

Before this change:

```repl
$ nix repl -f .
nix-repl> :p haskellPackages.changelog-d.meta.maintainers
[ ]
```

after this change:

```repl
$ nix repl -f .
nix-repl> :p haskellPackages.changelog-d.meta.maintainers
[
  {
    email = "nixpkgs@roberthensing.nl";
    github = "roberth";
    githubId = 496447;
    matrix = "@roberthensing:matrix.org";
    name = "Robert Hensing";
  }
]
```

This is part of the #531180 work and can probably be landed already as it already provide an improvement regardless of the other changes.

These changes don't trigger any rebuilds.


- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].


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
GitHub: https://github.com/NixOS/nixpkgs/pull/594070
base-commit: 8ff9574f368b9040d01fb749c16fa7709bf85c0d
