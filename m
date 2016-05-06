From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: I don't believe super in extends is the unmodified input
Date: Fri, 06 May 2016 22:09:56 +0000
Message-ID: <15280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15280
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I was trying to override my default emacs to be no X.  I set the following in my _config.nix_ file
``` nix
packageOverrides = super: { emacs24 = super.emacs24-nox; };
```
and discovered it causes an infinite recursion error.

I eventually tracked the issue down to the fact that `emacs24-nox` is defined in terms of `emacs24` and the `extends` function is defined as
``` nix
# Modify the contents of an explicitly recursive attribute set in a way that
# honors `self`-references. This is accomplished with a function
#
#     g = self: super: { foo = super.foo + " + "; }
#
# that has access to the unmodified input (`super`) as well as the final
# non-recursive representation of the attribute set (`self`).
# ... <snip> ...
extends = f: rattrs: self: let super = rattrs self; in super // f self super;
```
which means that the `super` argument passed to `packageOverrides` (it is wrapped to eat the `self` argument) is not the unmodified input as the comment above says (which would be something like `fix rattrs`) but rather the original input evaluated at the final output.

In terms of my override this means
``` nix
emacs24 = super.emacs24-nox = self.emacs24.override { ... };
```
creating the infinite recursion. Is this intended behavior or a mistake?  Should `extends` be
``` nix
extends = f: rattrs: self: rattrs self // f self (fix rattrs);
```
or would this break other things even worse?
## Technical details
- System: CentOS 6.7
- Nix version: nix-env (Nix) 1.10
- Nixpkgs version: 16.03pre78490.8257111

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15280
