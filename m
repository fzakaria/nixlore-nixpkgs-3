From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Deprecate packageOverrides?
Date: Mon, 09 Jul 2018 19:57:57 +0000
Message-ID: <43266@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43266
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`packageOverrides` is replaced by overlays as far as functionality goes, and has a number of disadvantages:

- Learning/documentation overhead. We have 3 distinct things with the word override in them: `packageOverrides`, `pkg.override` introduced by `callPackage`, and `pkg.overrideAttrs` introduced by `stdenv.mkDerivation`. This is very confusing to beginners (it was to me as well, and we didn't have overlays at the time). Additionally, `packageOverrides` shares a space with overlays while being less powerful.
- Unwieldy composition. I seem to recall there being some trick involving something like `self: let super = self.pkgs;` to get an approximation of what overlays provide, but it inrtoduces a fixpoint in each layer AFAIU. I personally don't know exactly how this works, but overlays are pretty clear in this respect.

For this reason, I think it would be nice to deprecate `packageOverrides` (remove it from docs in favour of overlays, add a warning when nixpkgs is evaluated with `config.packageOverrides` set) and eventually remove it completely, leaving perhaps only an explanatory error message. The warning/error messages should explain how to turn a `packageOverrides` function into an overlay to ease use of existing third-party documentation.

Any opinions on whether this is a good idea at all, further practical considerations, or any other relevant commentary welcome!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43266
