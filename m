From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/12] all-packages.nix: move defaults to package files continues^2
Date: Tue, 19 Feb 2019 01:02:31 +0000
Message-ID: <56026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56026
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# What? Why?

A continuation of #55129 and #55732. Another noop.

# `git log`

- *: move defaults to package file

A bunch of these.

- xmonad_log_applet: move defaults to package file, cleanup

  These are already inherited in the parent derivation.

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

- On x86_64-linux: noop
- On aarch64-linux: noop
- On x86_64-darwin: noop

/cc @7c6f434c from #55129 and @bendlas, @volth, @samueldr from #55732

---
GitHub: https://github.com/NixOS/nixpkgs/pull/56026
base-commit: 266315c91d5e4a6d7b8465eb44d4f6af30d90b30
