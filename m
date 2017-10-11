From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] xcbuild: 0.1.1 -> 0.1.2-pre
Date: Wed, 11 Oct 2017 05:30:36 +0000
Message-ID: <30306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30306
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I need this to build parts of the Darwin XNU kernel.

@matthewbauer a lot of the `darwin.*_cmds` packages seem to fail, but also failed before this update. Are those not expected to work?

- `adv_cmds`: `ld: library not found for -ltermcap`
- `basic_cmds`: works fine
- `developer_cmds`: works fine
- `network_cmds`: missing `-lipsec`
- `file_cmds`: `-Werror` nonsense
- `shell_cmds`: `bison: -y: missing operand`

---
GitHub: https://github.com/NixOS/nixpkgs/pull/30306
base-commit: 29f47751038d9c606a412da49387631e6ea9c9ce
