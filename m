From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] make mkDerivation lazier
Date: Tue, 17 Nov 2015 13:58:20 +0000
Message-ID: <11094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11094
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Up until now, it was not possible to access metadata of a package that
was marked as broken (or didn’t pass the license check).
So use cases like creating a list mapping derivation names to derivation
types (which e.g. haskellPackages would need) were not possible and
would simply throw an error, even though there should be no reason to
do so.

This commit draws the brokenness assertion from the toplevel of
mkDerivation into a strict field of the actual derivation call itself.
It also renames `licenseAllowed` to `checkValidity` and makes it a
true function.

That function should probably exposed in `lib/`, along with a function
to recursively filter out reverse dependencies for a broken package.
### Test file

I created [a gist](https://gist.github.com/Profpatsch/a9ade8e229953d31cdfd) to test a trivial usage of mkDerivation. It needs to be put into the `nixpkgs` root folder.
### Implications for nixpkgs
- `nix-env -qa` will not filter out invalid packages anymore (thanks to @vcunat)
- according to @peti, hydra finds out whether a package is marked as broken my accessing the derivation type and checking if that throws an assertion. It needs to be changed to use the actual value of the `meta.broken` attribute.
- ~~nixpkgs will do a complete rebuild~~

cc @vcunat @edolstra @peti

---
GitHub: https://github.com/NixOS/nixpkgs/pull/11094
base-commit: a8abf054eefa864a87675da49219db3663237f13
