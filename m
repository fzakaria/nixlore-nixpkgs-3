From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Add error context on module arguments evaluation.
Date: Tue, 14 Jul 2015 12:39:12 +0000
Message-ID: <8814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8814
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch adds additional error context to the evaluation of module arguments.  This display one extra line when `--show-trace` is used.

```
while evaluating the module argument `pkgs' in "/home/nicolas/nixos-dev/nixpkgs/foo.nix":
infinite recursion encountered
```

This way, this would be easier for users to analyze the error messages caused by the recent changes.
This patch add tests to ensure that both lines appear in the output, when an argument is used for computing `imports`-ed files, or used for computing `with pkgs.lib;`.

cc @shlevy @edolstra.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8814
base-commit: 0ba8f1b1dad44587c36bac83f5390626de3d1355
