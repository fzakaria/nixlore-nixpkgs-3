From: "utdemir" <utdemir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Print 'env .. loaded' to stderr instead of stdout
Date: Fri, 20 Mar 2015 13:56:28 +0000
Message-ID: <6910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6910
X-GitHub-Login: utdemir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a debugging output and printing it to stdout caused some headaches to me.

For example, I have an haskell programming environment, and want to use:

```
load-env-haskell cabal2nix . > default.nix
```

on my shell. But since load-env prints `env haskell loaded` first, it creates a syntax error in default nix.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/6910
base-commit: 19cd9f16a0e7908a37efa60ed70dd6f4f2eabc0d
