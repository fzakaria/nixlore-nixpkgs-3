From: "gonsolo" <gonsolo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] python3Packages.fasm: init at 0.0.2-unstable-2023-10-09; prjxray: init at 0.9.2
Date: Fri, 20 Nov 2026 00:56:23 +0000
Message-ID: <590687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/590687
X-GitHub-Login: gonsolo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261120005623.ljc3Zc-z1A5H1ORVLNn7R0R58vLQ55bW8_8eEXdBgkg@z>

Adds the last missing piece of the open Xilinx 7-series flow: yosys and `nextpnr-xilinx` are in nixpkgs, but turning nextpnr's FASM output into a bitstream needed prjxray, which needs `fasm`.

- `python3Packages.fasm: init at 0.0.2-unstable-2023-10-09`: the openXC7 fork, as asked for in the review of #251333. The fast ANTLR parser is built against nixpkgs' `antlr4_9` (4.9.3, the version upstream bundles as a jar) with the shared runtime; `fasm.parser.implementation` is `antlr`, not the textX fallback. Python tests and the C++ parser test pass.
- `prjxray: init at 0.9.2`: openXC7's release, matching the `prjxray-db` that `nextpnr-xilinx` bundles. Installs the C++ tools (`xc7frames2bit`, `bitread`, ...), the `prjxray` Python library, and `fasm2frames`/`bit2fasm` wrapped with their dependencies.

Tested on x86_64-linux: a blinky for a Digilent Nexys Video (`xc7a200tsbg484-1`) through `yosys` -> `nextpnr-xilinx` -> `fasm2frames` -> `xc7frames2bit` gives a 9,730,757-byte bitstream that configures the board and blinks its LEDs.

🤖 Generated with [Claude Code](https://claude.com/claude-code)

https://claude.ai/code/session_015ELuVQnxYfvRGHKgZVYXSZ

---
GitHub: https://github.com/NixOS/nixpkgs/pull/590687
base-commit: d71d0ace54e6f0ad7f7081d95ed3e31a556388d1
