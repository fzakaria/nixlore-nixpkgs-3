From: "LisannaAtHome" <LisannaAtHome@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: replaceDependency clobbers/ignores derivation attrs
Date: Mon, 12 Feb 2018 10:01:57 +0000
Message-ID: <34884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34884
X-GitHub-Login: LisannaAtHome
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[replaceDependency](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/replace-dependency.nix) is clobbering the attributes of the input derivation, failing to propagate them to the resulting derivation. The resulting derivation's attrs are just the standard ones that come with runCommand, since that's what ends up producing the derivation.

The fix for this is kind of nasty though. The attributes from the original derivation must be copied to the new derivation, and any recursive references (references to its $out path) in the values of any of the attributes must be fixed to point to the new derivation's $out path, just like they are fixed in the byte contents of the derivation result. In practice only strings need to be fixed, but strings can exist inside lists and attrsets, so all the attributes need to be traversed to make this correct.

For any derivations that are found along the traversal of the root derivation's attributes, they should also be replaceDependency'd and have their attributes fixed. Runtime dependencies which are only reachable at build-time and not from an attribute of the derivation don't need to have their attributes fixed, since in practice there's no way for Nix code to access them.

Multi-output derivations seem like the most prominent use-case that I suspect is broken with this issue.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34884
