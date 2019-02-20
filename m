From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] all-packages.nix: introduce and use `dontRecurseIntoAttrs`
Date: Wed, 20 Feb 2019 20:57:10 +0000
Message-ID: <56105@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56105
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# What? Why?

The first non-controversial noop commit of #45841. I find this thing very useful: it provides a single place you need to override to make `nix-env -qaP` evaluate all packages, which is very useful for testing.

I got tired of rebasing it and fixing conflicts all the time. Can we have it in nixpkgs too, please?

# `git log`

- all-packages.nix: introduce and use `dontRecurseIntoAttrs`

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

---
GitHub: https://github.com/NixOS/nixpkgs/pull/56105
base-commit: de2bb1094b7213d0604dc1d978dd1edd209c653e
