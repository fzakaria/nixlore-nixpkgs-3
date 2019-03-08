From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: introduce `nixpkgs.pkgsFun`, deprecate `nixpkgs.pkgs`
Date: Fri, 08 Mar 2019 08:47:13 +0000
Message-ID: <57067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57067
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# `git log`

- nixos: introduce `nixpkgs.pkgsFun`, deprecate `nixpkgs.pkgs`

  Despite what the description of `nixpkgs.pkgs` option said, the
  use of `nixpkgs.pkgs` actually produced 2x evaluation slowdown
  after a54a799d59f2a4fba2e119e0c42dbe96c2c74a68 because NixOS had
  to reevaluate `nixpkgs` to reapply overlays the second time.

  The use of `nixpkgs.pkgs` also complicates many things, e.g. why
  are `overlays` reapplied, but `configuration` is not? It also
  prevents proper `config` type checking via #56227.

  `nixpkgs.pkgsFun` approach is much simpler and doesn't have
  any of those problems, half of the code in that module can also be
  dropped after `nixpkgs.pkgs` option is completely removed.

  If such an option is really needed for optimizion purposes of
  `nixosTests` or whatever (which I doubt, note that e.g.
  NixOps users actually lose on average by using it for above
  reasons), it should be made `internal` and hidden from users.

# `nix-instantiate` environment

- Host OS: Linux 4.9, SLNOS 19.09
- Nix: nix-env (Nix) 2.2
- Multi-user: yes
- Sandbox: yes
- NIXPKGS_CONFIG:

```nix
{
  checkMeta = true;
  doCheckByDefault = true;
}
```

# `nix-env -qaP` diffs

- On x86_64-linux:
  - Updated (2):
    - tests.nixos-functions.nixos-test
    - tests.nixos-functions.nixosTest-test
- On aarch64-linux: ditto
- On x86_64-darwin: noop

/cc @roberth @Ericson2314 @matthewbauer from git-blame, @7c6f434c

---
GitHub: https://github.com/NixOS/nixpkgs/pull/57067
base-commit: e84cf5edad010da2bb9b8ed638b3bd190f3c08c3
