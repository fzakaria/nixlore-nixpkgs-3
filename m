From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nethack can't write to xlogfile
Date: Fri, 03 Jun 2016 06:39:20 +0000
Message-ID: <15942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15942
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

nethack cant write to the xlogfile (extended logfile).

```
Cannot open file xlogfile. This is a program bug.
Waiting for release of fcntl lock on xlogfile. (9 retries left).
Waiting for release of fcntl lock on xlogfile. (8 retries left).
Waiting for release of fcntl lock on xlogfile. (7 retries left).
Waiting for release of fcntl lock on xlogfile. (6 retries left).
Waiting for release of fcntl lock on xlogfile. (5 retries left).
Waiting for release of fcntl lock on xlogfile. (4 retries left).
Waiting for release of fcntl lock on xlogfile. (3 retries left).
Waiting for release of fcntl lock on xlogfile. (2 retries left).
Waiting for release of fcntl lock on xlogfile. (1 retries left).
Waiting for release of fcntl lock on xlogfile. (0 retries left).
I give up.  Sorry.
Some other process has an unnatural grip on xlogfile.
```
### Steps to reproduce
1. Install nethack
2. Run nethack
3. Die, Quit nethack, etc.
## Technical details

All the nethack writable files get ~~written~~ copied into ~/.config/nethack, then linked run nethack runs, except xlogfile
- System: 16.03.895.63b9785 (Emu)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.03.895.63b9785

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15942
