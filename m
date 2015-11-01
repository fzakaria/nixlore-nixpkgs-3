From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix-generate-from-cpan: large refactor
Date: Sun, 01 Nov 2015 01:15:30 +0000
Message-ID: <10768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10768
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit includes a substantial refactoring of `nix-generate-from-cpan`. This somewhat simplifies the code through the use of the CPAN::Meta module while adding the following features:
- The program now takes an optional maintainer on the command line that is subsequently added into the generated package.
- An attempt is made to convert the license specified inside the META.json or META.yaml file to a license in `stdenv.lib.licenses`.
- An attempt is made to disambiguate attribute names of packages whose package name is a reserved word in Nix (or known to be bound in the perlPackage expression).

The latter feature really only applies to the `if` package for now but I added a few additional keywords and such for completeness sake. In any case, the current (version 1) `nix-generate-from-cpan` produces the package
``` nix
{
  if = buildPerlPackage {
    name = "if-0.0606";
    src = fetchurl {
      url = mirror://cpan/authors/id/R/RJ/RJBS/if-0.0606.tar.gz;
      sha256 = "63d69282d6c4c9e76370b78d770ca720cea88cfe5ee5b612709240fc6078d50e";
    };
    meta = {
      description = "C<use> a Perl module if a condition holds (also can C<no> a module)";
      license = "perl";
    };
  };
}
```
while this proposed version 2 produces the package
``` nix
{
  if_ = buildPerlPackage rec {
    name = "if-0.0606";
    src = fetchurl {
      url = "mirror://cpan/authors/id/R/RJ/RJBS/${name}.tar.gz";
      sha256 = "63d69282d6c4c9e76370b78d770ca720cea88cfe5ee5b612709240fc6078d50e";
    };
    meta = {
      description = "C<use> a Perl module if a condition holds (also can C<no> a module)";
      license = with stdenv.lib.licenses; [ artistic1 gpl1Plus ];
      maintainers = [ maintainers.rycee ];
    };
  };
}
```
if the the command line option `-m rycee` was given. This more closely reflects the current de-facto style for Perl module packages.

Finally, due to the size of these changes I have also added myself as a co-maintainer of the package.

CC @edolstra as the current maintainer

---
GitHub: https://github.com/NixOS/nixpkgs/pull/10768
base-commit: 8f9aea9ccc1fda3fc3b1573d4afa9c26d96ad693
