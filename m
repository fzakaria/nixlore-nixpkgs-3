From: "cfricke" <cfricke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: exec -a broken on coreutils
Date: Tue, 26 Jul 2016 02:30:11 +0000
Message-ID: <17267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17267
X-GitHub-Login: cfricke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When executing `exec -a "name" sleep 1` bash fails to rename the current process to "name" (pass "name" as 0th argument) and exits with `name: unknown program 'name'`. I have verified with various different bash versions (.31, .49) on none-NixOS systems. This behavior is unique to NixOS, as far as I can tell. 
### Steps to reproduce
- Run bash with clean env: `env -i bash`
- Execute test command:

```
bash-4.3$ exec -a name sleep 1
name: unknown program ‘name’
Try 'name --help' for more information.
```
## Technical details
- System: 16.09pre87381.ddb7588 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: 16.09pre87381.ddb7588

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17267
