From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/systemd: add an option to suppress system units
Date: Thu, 18 Apr 2019 10:54:22 +0000
Message-ID: <59827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59827
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# What? Why?

Originally #59742, but I also comment-out a bunch of upstream units (e.g. `rescue` and `time-sync` things) on my NixOS+systemd systems anyway, so this feature is warranted even without that PR, IMHO.

# `git log`

- nixos/systemd: add an option to suppress system units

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
  - Updated (1):
    - tests.nixos-functions.nixos-test
- On aarch64-linux: ditto
- On x86_64-darwin: noop

---
GitHub: https://github.com/NixOS/nixpkgs/pull/59827
base-commit: 9289a39a6987db87bd53c84835b830996540be7a
