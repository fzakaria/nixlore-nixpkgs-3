From: "patrl" <patrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dwarf-fortress: tileset regression
Date: Tue, 06 Nov 2018 10:59:15 +0000
Message-ID: <49819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49819
X-GitHub-Login: patrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Since commit 290dd06d1422fbac5c1439af6f55ddea3cb5f044 (fixing dfhack) setting a custom tilset via the documented method has no effect.

### Steps to reproduce

Add the following to your `environment.systemPackages`. `"gemset"` can be substituted for any custom tileset.

```
(pkgs.dwarf-fortress-packages.dwarf-fortress-full.override {
      theme = "gemset";
    })
```

run `dfhack`. The vanilla tileset is used, whereas gemset should be used.

ping @bendlas @Lassulus again (sorry guys).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49819
