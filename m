From: "process0" <process0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Powerline git support is broken
Date: Sat, 11 Apr 2020 19:43:13 +0000
Message-ID: <85022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85022
X-GitHub-Login: process0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Current python powerline package is missing python `powerline-gitstatus` module dependency. 

**To Reproduce**

Installed powerline 
```
nix-env -iA nixos.python38Packages.powerline
```

Running `powerline-lint -d` returns 
```
failed to import module powerline_gitstatus
  in "/home/user/.config/powerline/themes/shell/default_leftonly.json", line 13, column 18:
    >--->--->--->---"function": "powerline_gitstatus.gitstatus",
```

**Expected behavior**

No error about failing to import gitstatus module.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85022
