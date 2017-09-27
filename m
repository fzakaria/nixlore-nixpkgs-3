From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Google earth package is limited to only i686 at all-packages.nix (but the expression appears to support x86-64)
Date: Wed, 27 Sep 2017 06:51:11 +0000
Message-ID: <29832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29832
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently on master:

```
pkgs/top-level/all-packages.nix
14780:  googleearth = callPackage_i686 ../applications/misc/googleearth { };
```

I can add a PR to prefer a non i686 callPackage, but I was also wondering how you could do a package override to override `callPackage_i686`?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29832
