From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos: zsh: setopt prompt_sp to workaround a zsh bug
Date: Mon, 19 Aug 2019 23:05:45 +0000
Message-ID: <66992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66992
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# What? Why?

See #38535. I took the fix by @Mic92 and tested it in all the ttys and ptys I ever use. It seems to work.

Closes #38535.

# `git log`

- nixos: zsh: setopt prompt_sp to workaround a zsh bug

  See #38535, properly fixing the prompt seems complicated, and this seems
  to work in all the ttys I checked.

  Suggested by @Mic92.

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

/cc @dtzWill

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66992
base-commit: 403132f9fc24dd639f893ef2ff3783b35e4ccd5b
