From: "freezeboy" <freezeboy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Difference between python3Packages & python37Packages
Date: Thu, 14 Mar 2019 18:17:02 +0000
Message-ID: <57654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/57654
X-GitHub-Login: freezeboy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

In unstable and nixos-19.03, `python3Packages` is defined as follows:

```nix
python3Packages = python3.pkgs;
```

But ` python37Packages` is defined differently :

``` nix
python37Packages = recurseIntoAttrs python37.pkgs;
```

I don't really understand why this difference

as a result we don't find the same package sets in both attribute-sets

---
GitHub: https://github.com/NixOS/nixpkgs/issues/57654
