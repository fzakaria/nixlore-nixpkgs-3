From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] aspellWithDicts: create derivation with aspell and selected dictionaries
Date: Fri, 16 Jun 2017 11:42:18 +0000
Message-ID: <26622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26622
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently, `aspell` checks the active profiles for dictionaries. While
this may be convenient, it does not work with `nix-shell` and it doesn't
allow any isolation.

This commit adds the possibility to use composition by creating a
derivation with `buildEnv` that contains `aspell` and selected
dictionaries.

Nix example:
```
my_aspell = aspellWithDicts(ps: with ps; [ en nl ])
```
`nix-shell` example:
```
nix-shell -p 'aspellWithDicts(ps: with ps; [ en nl ])'
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/26622
base-commit: 100cd2af5aadfb457037a989a0ac5c4437b66ea5
