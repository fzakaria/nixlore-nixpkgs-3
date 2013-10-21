From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: perlPackages.DBDPg: Not possible to override PostgreSQL version
Date: Mon, 21 Oct 2013 10:06:17 +0000
Message-ID: <1102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1102
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to build `DBD::Pg` with Pg 9.1 - the default is 9.2. I tried the following:
```
with import <nixpkgs> {
  config = {
    perlPackageOverrides = (p: {
      postgresql = p.postgresql91;
    });
  };
};
```
However, `DBDPg` is defined as:
```
  DBDPg = import ../development/perl-modules/DBD-Pg {
    inherit stdenv fetchurl buildPerlPackage DBI;
    inherit (pkgs) postgresql;
  };
```
So there is no reference to `__overrides` and thus my overriding isn't used. Furthermore, I can't override `DBDPg` because it's defined after `inherit _overrides`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/1102
