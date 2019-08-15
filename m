From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/4] Postgresql plugins fixes
Date: Thu, 15 Aug 2019 00:15:57 +0000
Message-ID: <66657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66657
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Found some failures: https://hydra.nixos.org/eval/1536115?filter=postgresqlPackages&compare=1536056&full=1#tabs-still-fail

- fix extension target dir for some plugins (cc @matthewbauer @ehamberg )
- build PG11 plugins on Hydra
- mark `tds_fdw` broken for newer PGs (cc @steve-chavez )
- check-meta: teach about `${pname}-${version}`, because I've got "name-missing" in:
    ```
    error: Package ‘«name-missing»’ in /home/ubuntu/danylo/nixpkgs/pkgs/servers/sql/postgresql/ext/tds_fdw.nix:23 is marked as broken, refusing to evaluate.
    ```
(cc @copumpkin @Synthetica9 @FRidh )
- replace some `throw`s with `meta.broken`. This is debatable, because packages are broken only for specific PG versions, and users don't know about this from new error message. But I still think it is a better option than `throw` (cc @marsam , related https://github.com/NixOS/nixpkgs/issues/36229)

I've built all with
```
$ nix-build -E 'with import ./.{}; with lib; flip filterAttrs postgresqlPackages (n: v: !v.meta.broken or false)'
$ nix-build -E 'with import ./.{}; with lib; flip filterAttrs postgresql11Packages (n: v: !v.meta.broken or false)'
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/66657
base-commit: 80396cf18a68139d386f5ab00db9f3449687e31c
