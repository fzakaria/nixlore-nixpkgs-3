From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] some `recurseIntoAttrs` hackery
Date: Sun, 17 Mar 2019 23:55:45 +0000
Message-ID: <45841.c473728719@nixpkgs.nixlore.dev>
In-Reply-To: <45841@nixpkgs.nixlore.dev>
References: <45841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45841#issuecomment-473728719
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My opinion on naming:
- `recurseIntoAttrs` should be called `hydraPackageSet :: Attrset -> Attrset`
- `dontRecurseIntoAttrs` should be called `packageSet :: String -> Attrset -> Attrset`
- `recurseIntoAttrsMaybe` should be called `packageSet`. Can you provide an insight on why some are "dont", and others are "maybe"? Is "all" your personal choice of "interesting" attrsets?

Also, a minor nitpick, I can suggest the following refactor to propagate package set name automatically:
```
inherit (lib.mapAttrs packageSet {
  nodePackages_10_x = callPackage ../development/node-packages/default-v10.nix { };
  nodePackages_8_x = callPackage ../development/node-packages/default-v8.nix { };
  nodePackages = nodePackages_8_x;
})
  nodePackages_10_x
  nodePackages_8_x
  nodePackages
;
```
