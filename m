From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gsd: replace with opengsd 1.24.3
Date: Wed, 30 Dec 2026 09:12:17 +0000
Message-ID: <581972.c8216048782@nixpkgs.nixlore.dev>
In-Reply-To: <581972@nixpkgs.nixlore.dev>
References: <581972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581972#issuecomment-8216048782
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230091217.inwDZakn637Va96goaugsUBN0Hk9BbHHEYuHKD72m6M@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 581972 --checkout commit --package opengsd`
Commit: `934cd647c7e5b59debf5787412e868639ec6543c`

---
### `x86_64-linux`

  ✅ 1 package built:

- opengsd

Package checks from this result, tested on x86_64-linux only with Node.js 26.15.1:
```console
$ /home/otavio/.cache/nixpkgs-review/pr-581972-5/results/opengsd-x86_64-linux/bin/gsd --version
1.24.3
$ /home/otavio/.cache/nixpkgs-review/pr-581972-5/results/opengsd-x86_64-linux/bin/gsd --help
GSD v1.24.3 — Git Ship Done
https://opengsd.net

Usage: gsd [options] [message...]
```
The help command printed all options and exited 0. The alias evaluates to `opengsd`; no passthru tests are defined. Version and native-addon install checks passed. Neither the build dependency graph nor the runtime closure contains Node.js 22. `nixfmt --check` and `git diff --check` passed.

The checkout log and report both identify head `934cd647c7e5b59debf5787412e868639ec6543c`. The package and release-note changes remain in separate commits.

The 1.24.3 changelog lists bug fixes with no new stated breaking changes. It applies the requested tools list in the terminal, RPC, and MCP interfaces, improves session and process checks, and continues truncated answers. The earlier no-backport recommendation remains because the replacement and 1.24 series change configuration and behavior.

Assisted-by: Codex (gpt-6.1-sol)
