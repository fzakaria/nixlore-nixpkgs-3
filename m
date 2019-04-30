From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nixos/znc: Fix config generator for certain null values
Date: Tue, 30 Apr 2019 22:14:20 +0000
Message-ID: <60543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60543
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The type of ZNC's config option specifies that a configuration like
```
config.User.paul = null;
```
should be valid, which is useful for clearing/disabling property sets
like Users and Networks. However until now the config generator
implementation didn't actually cover null values, meaning you'd get an
error like
```
error: value is null while a set was expected, at /foo.nix:29:10
```
This fixes the implementation to correcly allow clearing of property
sets.

###### Motivation for this change

###### Things done

- [x] Tested that `znc.configFile` can be evaluated and generates a valid znc config file for such `null` values.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/60543
base-commit: 9db70b6a2ad49e68893a8039cd2f3fd1446063b2
