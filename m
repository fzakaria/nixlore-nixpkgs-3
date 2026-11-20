From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] python3Packages.litex, python3Packages.litedram: init at 2026.08
Date: Fri, 20 Nov 2026 02:45:33 +0000
Message-ID: <590718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590718
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120024533.A8odmbZkumwZeEI0Ej9Aa8wCWGv5N_SH9L58DWf-K9U@z>

Packages LiteX and LiteDRAM at the current release, so `litedram_gen` can generate standalone DDR3 controllers, here for a Digilent Nexys Video built with the open yosys / nextpnr-xilinx / prjxray flow (#590687).

- `python3Packages.litex: init at 2026.08`
- `python3Packages.litedram: init at 2026.08`

Adapted from #480895, which is stale and has merge conflicts. Its two patches touch only the SoC software build and VexRiscv SMP netlist generation, and no longer apply to 2026.08, so they are left out.

Tests that need sister cores (liteeth, litespi, ...), a VexRiscv CPU package, litex-boards, a RISC-V toolchain, Verilator with pexpect, git, `/bin/bash` or OpenOCD are disabled, each with a reason in the expression. litex: 1368 passed; litedram: 338 passed.

Tested on x86_64-linux: `litedram_gen` produces the Nexys Video's DDR3 controller, and a Verilator simulation of it (`--sim`) under real read/write traffic passes.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_015ELuVQnxYfvRGHKgZVYXSZ

---
GitHub: https://github.com/NixOS/nixpkgs/pull/590718
base-commit: b8697b4fbc2b6ef0a9d02a6911be2b4eea5c4763
