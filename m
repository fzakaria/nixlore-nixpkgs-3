From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] random cleanups and a tiny fix
Date: Sun, 03 Feb 2019 20:27:05 +0000
Message-ID: <55138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55138
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# `git log`

- doc: fix some indent
- nixos: rippled: fix indent
- nixos: version: cleanup a bit
- nixos: rippled: fix type

  The old state is clearly a bug.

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
  - Updated (1):
    - tests.nixos-functions.nixos-test

- On aarch64-linux: ditto
- On x86_64-darwin: noop

---
GitHub: https://github.com/NixOS/nixpkgs/pull/55138
base-commit: a0e9413efff1982eb91d3ffe655717dfa94aae55
