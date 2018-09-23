From: "moaxcp" <moaxcp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot update system
Date: Sun, 23 Sep 2018 00:30:22 +0000
Message-ID: <47199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47199
X-GitHub-Login: moaxcp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When I run a rebuild I get an sqlite error. I'm not sure how to fix this.


### Steps to reproduce

```
0 + n1 john # nixos-rebuild --upgrade switch
unpacking channels...
error: executing SQLite query 'select id, hash, registrationTime, deriver, narSize, ultimate, sigs, ca from ValidPaths where path = ?;': disk I/O error (in '/nix/var/nix/db/db.sqlite')
(use '--show-trace' to show detailed location information)
building Nix...
error: executing SQLite query 'select id, hash, registrationTime, deriver, narSize, ultimate, sigs, ca from ValidPaths where path = ?;': disk I/O error (in '/nix/var/nix/db/db.sqlite')
(use '--show-trace' to show detailed location information)
error: executing SQLite query 'select id, hash, registrationTime, deriver, narSize, ultimate, sigs, ca from ValidPaths where path = ?;': disk I/O error (in '/nix/var/nix/db/db.sqlite')
(use '--show-trace' to show detailed location information)
/tmp/nixos-rebuild.3MExGY/nix
building the system configuration...
error: executing SQLite query 'select id, hash, registrationTime, deriver, narSize, ultimate, sigs, ca from ValidPaths where path = ?;': disk I/O error (in '/nix/var/nix/db/db.sqlite')
(use '--show-trace' to show detailed location information)
```

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

N/A

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47199
