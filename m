From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fetchdarcs fetches into a fixed build directory
Date: Mon, 12 Sep 2016 08:13:34 +0000
Message-ID: <18528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18528
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Fetchdarcs calls `darcs get` into `$out`, which is wrong, as `$out` is the directory where the `fetchdarcs` derivation lives. It works fine if only one version of one derivation on the system is fetched via darcs, but fails in other cases.
### Steps to reproduce
- Install an existing package that uses fetchdarcs.
- Write a package using `fetchdarcs`, and try to build it.
## Technical details
- System:  16.09pre89269.8512747 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre89269.8512747"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18528
