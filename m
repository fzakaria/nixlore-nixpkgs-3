From: "BrianHicks" <BrianHicks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.ormolu is broken
Date: Sun, 29 Dec 2019 12:21:13 +0000
Message-ID: <76638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/76638
X-GitHub-Login: BrianHicks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Ormolu (a Haskell formatter) is broken in nixpkgs-unstable as of 5a3c1eda46ef4b0bbd782d5b6443a0dd9263d094

**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell -p haskellPackages.ormolu`

**Expected behavior**
I expected to get the ormolu formatter in `$PATH`.

Instead, I get a broken package message. If I follow the instructions there I get this message:

```
Setup: Encountered missing dependencies:
ghc-lib-parser ==8.8.1
```

I imagine it just needs to be jailbroken but I'm not sure how to do that.

**Metadata**

```
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.2.0, macOS 10.15.2`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.1`
 - channels(brianhicks): `"darwin, nixpkgs-20.03pre206486.a8fc904c7c0"`
 - nixpkgs: `/Users/brianhicks/.nix-defexpr/channels/nixpkgs`
```

but I am using nix inside a project with versions managed by `niv` so the channel version there is not necessarily correct for this issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/76638
