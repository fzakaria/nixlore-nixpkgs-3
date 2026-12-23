From: "delafthi" <delafthi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opencode: 2.6.6 -> 2.6.7
Date: Wed, 23 Dec 2026 10:20:09 +0000
Message-ID: <606322.c7988793770@nixpkgs.nixlore.dev>
In-Reply-To: <606322@nixpkgs.nixlore.dev>
References: <606322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606322#issuecomment-7988793770
X-GitHub-Login: delafthi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 606322`
Commit: `eae24f4df14444fd1e704d53dcc59895124395c6`

---
### `x86_64-linux`

  ✅ 2 packages built:

- opencode
- opencode-desktop

---
### `aarch64-linux`

  ❌ 1 package failed to build:

- opencode-desktop

  ✅ 1 package built:

- opencode

---

opencode-desktop
<pre>error: failed to run custom build command for `terminal v0.0.1 (/build/source/packages/desktop/crates/terminal)`

Caused by:
  process didn&#x27;t exit successfully: `/build/source/packages/desktop/target/release/build/terminal-347455a0db296232/build-script-entry` (exit status: 1)
  --- stdout
  cargo:rustc-check-cfg=cfg(terminal_wasm_guest)
  cargo:rerun-if-changed=build_support/entry.rs
  cargo:rerun-if-changed=build.rs
  cargo:rerun-if-changed=build_support.rs
  cargo:rerun-if-changed=build_support/cache.rs
  cargo:rerun-if-changed=build_support/command.rs
  cargo:rerun-if-env-changed=GHOSTTY_VT_LIB
  cargo:rerun-if-env-changed=GHOSTTY_VT_CACHE_DIR
  cargo:rerun-if-env-changed=GHOSTTY_SOURCE_DIR
  cargo:rerun-if-env-changed=GHOSTTY_ZIG_SYSTEM_DIR
  cargo:rerun-if-env-changed=ZIG

  --- stderr
  terminal build: `zig build -Demit-lib-vt=true` timed out after 600.1s (limit 600s)
warning: build failed, waiting for other jobs to finish...</pre>
