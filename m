From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos:trunk-combined eval fails on Hydra (not enough memory)
Date: Mon, 11 Jun 2018 11:11:11 +0000
Message-ID: <41835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41835
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

the last few Hydra evals of `nixos:trunk-combined` have failed, either  with a memory problem

```
Errors occurred at 2018-06-11 02:27:17.
hydra-eval-jobs returned exit code 1:
GC Warning: Failed to expand heap by 10737418240 bytes
Can't start up: not enough memory
```

or with some other internal error (`signal 9`).

Looks like a variation of #40456.

This delays the `nixos-unstable` channel, which is evaluated only every 12 hours.

### Steps to reproduce

See https://hydra.nixos.org/jobset/nixos/trunk-combined#tabs-evaluations

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41835
