From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/6] [WIP] Fix nixpkgs evaluate
Date: Sat, 25 Nov 2017 06:55:11 +0000
Message-ID: <32019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32019
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
https://github.com/NixOS/nixpkgs/issues/31884
I wanted to do a query on all packages to get some derivation attributes but found that some attribute values in `all-packages.nix` don't evaluate.

Also, this fixes some obscure bugs with `.override`, see https://github.com/NixOS/nixpkgs/issues/11226#issuecomment-345906810

###### Things done
This is an attempt to fix evaluation, but it is more like proof-of-concept and not really mergeable.
Especially the removed cross-compilation stuff may be show-stopper, but I hope there should be workarounds (cc @Ericson2314)

This mostly moves asserts and throws inside `buildInputs` attribute, so we delay evaluation failure to step when derivation is about to evalute.
Sorry, I'm not proficient in git, so ignore python-collision related commit. I'll remove it in next PR

---
GitHub: https://github.com/NixOS/nixpkgs/pull/32019
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
