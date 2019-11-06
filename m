From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wine: clean up versions
Date: Wed, 06 Nov 2019 17:49:28 +0000
Message-ID: <72914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/72914
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
repology reports some issues with the package name and version.

```
2019-11-04 12:10:39   wine-staging: ERROR: name "wine-4.17-staging" does not end with version "4.17"
2019-11-04 12:10:39   winePackages.staging: ERROR: name "wine-4.17-staging" does not end with version "4.17"
2019-11-04 12:10:39   wineWowPackages.staging: ERROR: name "wine-wow-4.17-staging" does not end with version "4.17"
```

It should end with the version, not "staging".

So we could just call the package `wine-staging-4.17`. But we should be consistent here!

All the wine versions and attribute names are messed up.

https://nixos.org/nixos/packages.html?channel=nixos-19.09&query=wine

wine-4.0.2 | wine
wine-4.0.2 | winePackages.stable
wine-4.14 | winePackages.unstable
wine-4.14-staging | wine-staging
wine-4.14-staging | winePackages.staging

Why is "staging" in the package name but "unstable" not? Is there even a difference?

So i would remove "staging" from "wine-4.14-staging".

**Metadata**
master

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: wine
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/72914
