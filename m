From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/38] all-packages.nix: move defaults to package files
Date: Sun, 03 Feb 2019 15:58:20 +0000
Message-ID: <55129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55129
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# What?

A bit of noop cleanups followed by a first patchset in a series that moves package option defaults (like `whateverSupport = false`) from `all-packages.nix` to the package expressions themselves.

I take specific care not to rename or drop any `config` options here (I do add some as a side-effect, though).

# Why?

Because definitions in `all-packages.nix` and package expression frequently conflict. It also makes #50643 (which itself is motivated by a proper implementation of #12877) much easier to do.

# `git log`

- dwm: cleanup whitespace
- dysnomia: cleanup whitespace
- pulseaudioFull, libpulseaudio-vanilla: cleanup

  These are already inherited in the parent derivation.
- top-level: fix a typo
- top-level: cleanup whitespace
- lib: tiny cleanup
- *: move defaults to the package file

A bunch of these.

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

/cc @matthewbauer @7c6f434c, I guess

---
GitHub: https://github.com/NixOS/nixpkgs/pull/55129
base-commit: abac6afe93a60c6078c7d86b93fbbace4da3b363
