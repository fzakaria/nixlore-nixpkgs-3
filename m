From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] setup-hooks: do not pass missing dirs to find
Date: Thu, 12 May 2016 10:33:46 +0000
Message-ID: <15405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15405
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`find` fails when called with an inexistent search path.
That situation may arise when the output is created after by a postFixup hook.

I discovered the bug while building the nss package for #15339. 
In that case, the "tools" output is only creted in the postFixup hook by the `moveToOutput bin "$tools"` [here](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/nss/default.nix#L82).

More generally, the multiple output features increases the risk to encounter empty or missing prefixes during the build.

The issue was introduced by a refactoring in d71a4851e8a2ef52f6d806d65822290cdbae8804.
This PR fixes my comment on that commit. ([here](https://github.com/NixOS/nixpkgs/commit/d71a4851e8a2ef52f6d806d65822290cdbae8804#commitcomment-17408979))

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15405
base-commit: 019e9a9aa673e4d8ebfcfc968a43ffff9c8f257c
