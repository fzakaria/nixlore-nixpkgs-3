From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Fix #7272 - re-Add modulesPath and add error context on module arguments evaluation.
Date: Wed, 13 May 2015 20:54:18 +0000
Message-ID: <7835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7835
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This modification undo the modifications related to `modulesPath` and use it in the installer to ensure that we do not brake this accidentally.  As there is no module logic for the moment, which can be used to replace the `modulesPath` argument, I prefer to add it back in the mean time.

In addition, this patch add an error context which, display one extra line of information when --show-trace is used.

```
while evaluating the module argument `pkgs' in "/home/nicolas/nixos-dev/nixpkgs/foo.nix":
infinite recursion encountered
```

This error message worked for `modulesPath` before this modification which re-enables it, and it also works for the now deprecated use of `with pkgs.lib;`.

@wizeman, can you confirm if this fix your issues?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7835
base-commit: ed9455838cff55b6b6cc118b38666bc28fb4d5b8
