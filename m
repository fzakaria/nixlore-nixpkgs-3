From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] nixos: doc: include all modules in manual generation
Date: Mon, 18 Feb 2019 22:36:39 +0000
Message-ID: <56020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56020
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# What? Why?

An edited version of #47177. See commit messages below.

# `git log`

- nixos: doc: include all modules in manual generation

  Before this change `man 5 configuration.nix` would only show options of modules in
  the `baseModules` set, which consists only of the list of modules in
  `nixos/modules/module-list.nix`

  With this change applied all modules included in `configuration.nix` file will
  be used instead.

  This makes configurations with custom modules self-documenting. It also means
  that importing non-`baseModules` modules like `gce.nix` or `azure.nix`
  will make their documentation available in `man 5 configuration.nix`.

  This was originally implemented in #47177, edited for more configurability and
  rebased onto master by @oxij.

- nixos: doc: increase maxdepth for xsltproc

  See https://github.com/NixOS/nixpkgs/issues/37903#issuecomment-376618117
  for details. With the previous patch and some custom modules included in
  `configuration.nix` the above bug is very easy to trigger.

  This is a simplest workaround I have. A proper solution would look like
  https://github.com/NixOS/nixpkgs/issues/37903#issuecomment-376980838.

# `nix-instantiate` environment

- Host OS: Linux 4.9, SLNOS 19.03
- Nix: nix-env (Nix) 2.1.3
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

/cc original author of #47177 @arianvp, documentation aficionados @grahamc @vcunat

---
GitHub: https://github.com/NixOS/nixpkgs/pull/56020
base-commit: 9b3e5a3aab728e7cea2da12b6db300136604be3a
