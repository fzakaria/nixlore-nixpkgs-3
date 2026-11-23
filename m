From: "r-ryantm" <r-ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] vim: 9.2.1252 -> 9.2.1628
Date: Mon, 23 Nov 2026 02:24:30 +0000
Message-ID: <591944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591944
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261123022430.MKJF8E02AUTRk6f144uPw_EvKVrg4scR6YX86UApyEM@z>

Updates Vim to 9.2.1628, which fixes 18 security advisories, one of them high severity. It also cuts how much a Vim update rebuilds, so that future updates fit on `master`.

[Changes since 9.2.1252](https://github.com/vim/vim/compare/v9.2.1252...v9.2.1628)

## Commits

- **`neovimUtils.grammarToPlugin: drop unused plugin hooks`**: Tree-sitter grammars have no help files, Vim commands or Lua modules, but they were built with the hooks for all three. That made all 320 of them depend on Vim and Neovim.
- **`neovim: fix wrapper check passing on startup errors`**: Since Neovim 0.13, `nvim -e` exits 0 even when the config has errors, so the wrapper's check no longer caught them. This only affects wrappers that set `doCheck`. `neovim.tests.failed_check` covers it.
- **`vim: 9.2.1252 -> 9.2.1628`**: The update.
- **`vim.tests.test-suite: fix on Darwin`**: Vim's own test suite now passes on Darwin. It was missing tools, and the macOS clipboard isn't available to Nix builds.

## Rebuilds

| | x86_64-linux | aarch64-darwin |
|---|---|---|
| This PR | 507 | 503 |
| A Vim update before this PR | 503 | 500 |
| A Vim update after this PR | 183 | 180 |

This is just over the 500 where `staging` should be considered. It targets `master` because of the security fixes.

## Security fixes

| Fixed in | Advisory | Severity | Summary |
|---|---|---|---|
| 9.2.1308 | GHSA-p99j-mfjp-r4cg | medium | Insecure Socket Directory |
| 9.2.1309 | GHSA-26qr-jvfj-hcwm | low | Heap Buffer Overflow with Crafted Spell File |
| 9.2.1342 | GHSA-pp46-p33v-78rf | low | Command Execution via CSS Omni-Completion |
| 9.2.1346 | GHSA-cgcr-vx5v-wf6q | low | Command Execution via PowerShell Keyword Lookup |
| 9.2.1352 | CVE-2026-134832 | low | 'tagsecure' Bypass via Escaped URL in Tags File |
| 9.2.1421 | GHSA-6mf5-6cf6-hf9c | medium | Windows: job_start() and system() run executables from cwd |
| 9.2.1540 | CVE-2026-154491 | medium | Arbitrary Ex Command Execution via File Names in C Omni-Completion |
| 9.2.1541 | CVE-2026-155334 | medium | Out-of-bounds Read in Terminal OSC String Handling |
| 9.2.1542 | CVE-2026-155335 | medium | Out-of-bounds Read via Shared Node Reference in Spell File |
| 9.2.1543 | CVE-2026-155336 | medium | Out-of-bounds Read and Untrusted Pointer Dereference via Spell File Prefix Tree |
| 9.2.1544 | CVE-2026-155337 | medium | Arbitrary Code Execution via Netrw Menu Construction |
| 9.2.1545 | CVE-2026-155333 | medium | Arbitrary Command Execution via Directory Name in Hare Filetype Detection |
| 9.2.1606 | CVE-2026-160590 | medium | Arbitrary Command Execution via Directory Name in Ruby Filetype Plugin |
| 9.2.1607 | CVE-2026-160589 | medium | Arbitrary Command Execution via Directory Name in Cucumber Filetype Plugin |
| 9.2.1608 | CVE-2026-160591 | **high** | Arbitrary Command Execution via Key Codes Set from a Modeline |
| 9.2.1609 | CVE-2026-160592 | medium | Arbitrary command execution when opening a file below a directory with backticks |
| 9.2.1610 | CVE-2026-160593 | medium | Code injection via crafted file names in netrw |
| 9.2.1611 | CVE-2026-160641 | medium | Code execution via gf on a crafted Vim import line |

## Testing

On x86_64-linux, aarch64-linux and aarch64-darwin:

- Built every changed package that isn't marked broken.
- Ran `vim.tests`, `neovim.tests`, `tests.vim` and the `nvim-treesitter` tests. All pass.

These plugins fail to build because of dependencies this PR doesn't change:

- `vimPlugins.moveline-nvim` on all three platforms
- `vimPlugins.windsurf-nvim` and `vimPlugins.vectorcode-nvim` on aarch64-darwin

---
GitHub: https://github.com/NixOS/nixpkgs/pull/591944
base-commit: 187090a5b8be01e1cfd25c0e69d9638017ab1dff
