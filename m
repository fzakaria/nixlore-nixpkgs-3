From: "thunze" <thunze@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.dedalus: init at 3.0.5
Date: Tue, 15 Dec 2026 00:57:27 +0000
Message-ID: <600199.c7719325993@nixpkgs.nixlore.dev>
In-Reply-To: <600199@nixpkgs.nixlore.dev>
References: <600199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/600199#issuecomment-7719325993
X-GitHub-Login: thunze
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff LGTM! However, it looks like this package doesn't build on darwin. Missing `omp.h` [apparently](https://github.com/thunze/nixpkgs-review-gha/actions/runs/49400241020/job/152073522386#step:6:1326).

We have two options here:

- Fix the darwin build, or
- Narrow platform support to `lib.platforms.linux` via `meta.platforms`

## :x: `nixpkgs-review` result for [#600199](https://github.com/NixOS/nixpkgs/pull/600199)

Generated using [`nixpkgs-review-gha`](https://github.com/Defelo/nixpkgs-review-gha) ([`b0cc51e`](https://github.com/Defelo/nixpkgs-review-gha/commit/b0cc51ee0f6c9184a573102f314ccaf77a8321a6))

Command: `nixpkgs-review pr 600199`
Commit: [`dbbb3589e8618d90bda3f9912770f143316735c8`](https://github.com/NixOS/nixpkgs/commit/dbbb3589e8618d90bda3f9912770f143316735c8) ([subsequent changes](https://github.com/NixOS/nixpkgs/compare/dbbb3589e8618d90bda3f9912770f143316735c8..pull/600199/head))
Merge: [`c079e687ec9c5566bd7ce174fd5cb20752dc5ba7`](https://github.com/NixOS/nixpkgs/commit/c079e687ec9c5566bd7ce174fd5cb20752dc5ba7)

Logs: https://github.com/thunze/nixpkgs-review-gha/actions/runs/49400241020/attempts/2

---
### `x86_64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.dedalus
- python314Packages.dedalus

---
### `aarch64-linux`

  :white_check_mark: 2 packages built:

- python313Packages.dedalus
- python314Packages.dedalus

---
### `aarch64-darwin` (sandbox = relaxed)

  :x: 2 packages failed to build:

- python313Packages.dedalus
- python314Packages.dedalus
