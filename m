From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] nixos: zsh: add more helpful documentation into generated files
Date: Sat, 24 Aug 2019 06:00:09 +0000
Message-ID: <67376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67376
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# What? Why?

See discussion in #38535 after https://github.com/NixOS/nixpkgs/pull/38535#issuecomment-521046953.

# `git log`

- nixos: zsh: move NixOS-specific variables from /etc/zshrc to /etc/zshenv

  We want these to be set even when /etc/zshrc loading is disabled.

- nixos: zsh: reorder /etc/zshrc a little bit, add more helpful documentation

# `nix-instantiate` environment

- Host OS: Linux 4.9, SLNOS 19.09
- Nix: nix-env (Nix) 2.2.2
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

- On x86_64-linux: noop
- On aarch64-linux: noop
- On x86_64-darwin: noop

---
GitHub: https://github.com/NixOS/nixpkgs/pull/67376
base-commit: 4aa6cc3de1a50cb0d1f960e74f2a1f2a47e9cdf2
