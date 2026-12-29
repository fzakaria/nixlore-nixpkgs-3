From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gsd: replace with opengsd 1.24.3
Date: Tue, 29 Dec 2026 09:14:05 +0000
Message-ID: <581972.c8180583827@nixpkgs.nixlore.dev>
In-Reply-To: <581972@nixpkgs.nixlore.dev>
References: <581972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581972#issuecomment-8180583827
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229091405.mozj-l-c1eqtAoovNpJc0Hun6MMA8oIr7b6P8_GLrhc@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 581972 --checkout commit --package opengsd`
Commit: `cd968fbaaac82dd57c29ec364fb45589787e1350`

---
### `x86_64-linux`

  ✅ 1 package built:

- opengsd

Package checks for this head, tested on x86_64-linux only with Node.js 26.15.1:
```console
$ /home/otavio/.cache/nixpkgs-review/pr-581972/results/opengsd-x86_64-linux/bin/gsd --version
1.24.2
$ /home/otavio/.cache/nixpkgs-review/pr-581972/results/opengsd-x86_64-linux/bin/gsd --help
GSD v1.24.2 — Git Ship Done
https://opengsd.net

Usage: gsd [options] [message...]
```
The help command printed the options and exited 0. The version and native-addon install checks passed. `gsd.drvPath == opengsd.drvPath` evaluated to `true`; no `passthru.tests` are defined. Neither the build dependency graph nor the runtime closure contains Node.js 22. `nixfmt --check` and `git diff --check` passed.

This run checked out `cd968fbaaac82dd57c29ec364fb45589787e1350` directly from a verified PR snapshot, which avoids the stale merge ref seen in the previous run. The updated Pi terminal addon requires system `libxcb`; the package now declares it.

No backport is recommended. The 1.24 series changes worktree-name validation before cleanup, requires allowed commands for command-valued configuration, and stops offering Anthropic Vertex setup.

Assisted-by: Codex (gpt-6.1-sol)
