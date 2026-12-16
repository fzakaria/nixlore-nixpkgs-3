From: "tembleking" <tembleking@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] sysdig-cli-scanner: pass --dbpath after the mcp subcommand
Date: Wed, 16 Dec 2026 09:25:01 +0000
Message-ID: <603120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603120
X-GitHub-Login: tembleking
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The wrapper prepends `--dbpath` to every invocation, so `sysdig-cli-scanner mcp` fails: the CLI only recognises `mcp` as a subcommand when it is the first argument, and otherwise treats it as an image name (`flag -a, --apiurl is required...`).

This keeps `mcp` first and passes `--dbpath` after it, which the MCP subcommand accepts.

## Things done
- Built on aarch64-darwin
- Tested `sysdig-cli-scanner mcp` starts and answers `initialize`; `--version` and normal scan path unchanged

---
GitHub: https://github.com/NixOS/nixpkgs/pull/603120
base-commit: 9758c2fa64e23d21947b316945730c55fad0de2f
