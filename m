From: "otavio" <otavio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gsd: replace with opengsd 1.24.3
Date: Fri, 11 Dec 2026 16:59:16 +0000
Message-ID: <581972.c7628005136@nixpkgs.nixlore.dev>
In-Reply-To: <581972@nixpkgs.nixlore.dev>
References: <581972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581972#issuecomment-7628005136
X-GitHub-Login: otavio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261211165916.Vq-lNwtA5fvgRx0c3nnx11DXkqEjs0jARk4sdchYdn4@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 581972 --checkout commit --package opengsd`
Commit: `28d6daed7098faa9e03067217fc93288c5f94507`

---
### `x86_64-linux`

  ✅ 1 package built:

- opengsd

Package checks for this head, tested on x86_64-linux only with Node.js 24.22.3:

- From the review result, `bin/gsd --version` printed `1.23.0`.
- `bin/gsd --help` printed usage and exited 0.
- `gsd.drvPath == opengsd.drvPath` evaluated to `true`.
- No `passthru.tests` are defined.
- Version and native-addon install checks passed.
- No Node.js 22 was found in the build dependency graph or runtime closure.

The current-master build failure was fixed by declaring system `libgit2` for both the Rust engine build and the packaged addon. This run used a verified PR revision snapshot and an explicit checkout of `28d6daed7098`, avoiding the stale merge ref used by the earlier invalid run.

Assisted-by: Codex (gpt-6.1-sol)
