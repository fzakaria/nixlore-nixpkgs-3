From: "jgillich" <jgillich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: bumblebee bash completion: have: command not found
Date: Tue, 10 Nov 2015 08:12:36 +0000
Message-ID: <10936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10936
X-GitHub-Login: jgillich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is impossible to search for, but I think it is a bug.

```
+ . /run/current-system/sw/etc/bash_completion.d/bumblebee
++ have optirun
++ local p=/run/current-system/sw/bin/command-not-found
++ '[' -x /run/current-system/sw/bin/command-not-found -a -f /nix/var/nix/profiles/per-user/root/channels/nixos/programs.sqlite ']'
++ echo 'have: command not found'
have: command not found
```

Apparently, `have` got replaced by `_have`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10936
