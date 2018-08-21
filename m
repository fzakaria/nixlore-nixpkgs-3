From: "Ptival" <Ptival@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vscode: No GSettings schemas are installed on the system
Date: Tue, 21 Aug 2018 21:13:16 +0000
Message-ID: <45445@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45445
X-GitHub-Login: Ptival
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On nixos-unstable:
When trying to open file dialogs in VSCode, it crashes.
Running `code --verbose` gives me this error message:

```
(code:31701): GLib-GIO-ERROR **: 14:04:00.754: No GSettings schemas are installed on the system
```

There seems to be many instances of such a problem:
https://github.com/NixOS/nixpkgs/issues/26560
https://github.com/NixOS/nixpkgs/issues/24880
https://github.com/NixOS/nixpkgs/issues/21647

Here are two instance of fixes:
https://github.com/NixOS/nixpkgs/pull/26614/commits/87e6fde07250794d47819bad2f45863095b51ca4
https://github.com/NixOS/nixpkgs/commit/55657286709b481a2c6e31d8447d006e1fdd25d1

Not sure how to generalize those fixes to the vscode derivation though! :-(

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45445
