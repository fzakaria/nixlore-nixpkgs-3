From: "chris-martin" <chris-martin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Truecrypt wxGUI=false has no effect
Date: Tue, 02 Aug 2016 19:25:30 +0000
Message-ID: <17457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17457
X-GitHub-Login: chris-martin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The package definition sets `makeFlags = if wxGUI then "" else "NOGUI=1";`, but `makeFlags` is never used. The `builder.sh` script invokes `make` and does not refer to `makeFlags`. When `NOGUI=1` is actually passed to `make`, compilation fails.
### Steps to reproduce

Set `config.truecrypt.wxGUI` to `false` and run any `truecrypt` command. A GUI will open.
## Technical details

Nixpkgs version 16.03 or unstable (any, really - truecrypt is an old package that hasn't been touched in years)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17457
