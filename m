From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix.binaryCaches: always set https://cache.nixos.org
Date: Wed, 26 Jun 2019 12:34:31 +0000
Message-ID: <63810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63810
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There are many support questions when people add a new binary cache
and they suddenly lose nixos substitutions.

Most of the users want to keep that, so we're doing a breaking change.

Previously to disable all binary caches one had to do:

```
  nix.binaryCache = [];
```

Now the same is possible via:

```
  nix.binaryCache = lib.mkForce [];
```

# TODO

- [ ] nixos changelog
- [ ] test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63810
base-commit: c06b8b5988f8ab08cd874ef404f4a55116ceaafb
