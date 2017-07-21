From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stdenv: SHELL being prepended to makeFlags everytime buildPhase is called
Date: Fri, 21 Jul 2017 03:03:26 +0000
Message-ID: <27533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27533
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Because of [this line](https://github.com/NixOS/nixpkgs/blob/90afb0c10fe6f437fca498298747b2bcb6a77d39/pkgs/stdenv/generic/setup.sh#L734), everytime `buildPhase` is called, another `SHELL=$SHELL ` is being prepended to `makeFlags`. This should only be done once per sourcing of stdenv.sh.

### Steps to reproduce
In an empty directory:
```bash
touch Makefile
nix-shell -E '(import <nixpkgs>{}).stdenv.mkDerivation { name="x"; }'

[nix-shell:~/Test/shell]$ buildPhase
make flags: SHELL=/nix/store/lpk84rsbha199vm3k54498lqv2jswqj8-bash-4.4-p5/bin/bash    
[nix-shell:~/Test/shell]$ buildPhase
make flags: SHELL=/nix/store/lpk84rsbha199vm3k54498lqv2jswqj8-bash-4.4-p5/bin/bash SHELL=/nix/store/lpk84rsbha199vm3k54498lqv2jswqj8-bash-4.4-p5/bin/bash
```
### Possible ways to resolve (ordered from best to worst)
- Adding a function that abstracts the call of `make`, which would take an argument of the phase and handle accordingly while applying the `SHELL`, `-j` flags and such in all cases. Disadvantage: Another function. Advantage: Better abstraction.
- Moving `makeFlags="SHELL=$SHELL $makeFlags"` out of the function, having it run once per sourcing. Disadvantage: Variable is assigned in all cases, even if make isn't used; [This check for if a Makefile exists should be changed](https://github.com/NixOS/nixpkgs/blob/90afb0c10fe6f437fca498298747b2bcb6a77d39/pkgs/stdenv/generic/setup.sh#L730), because `makeFlags` would never be empty.
- Adding the argument `SHELL=$SHELL` to every make invocation in all methods that use it. Disadvantage: More bloat to the call of `make`.
- Making the reassigned `makeFlags` a local variable in all functions that use `make` (`buildPhase`, `checkPhase`, `installPhase` and `installCheckPhase`). Disadvantage: Replicated behaviour.

Or something else?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27533
