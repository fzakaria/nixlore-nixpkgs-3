From: "layus" <layus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Just strip everything by default
Date: Fri, 29 Apr 2016 21:14:10 +0000
Message-ID: <15087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15087
X-GitHub-Login: layus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Stripping binaries is of utmost importance to benefit from the closure-size changes.
To avoid missing custom paths (like /modules for php-like packages), strip the whole output.

This PR has the following advantages
1. It does not produce pointless warning about unrecognized filetypes;
2. It does strip _everything_ that strip can strip;
3. It does not ignore failures of strip (other than unrecognized filetypes).

I have tested it on some derivations (ldb, php) by fiddling around with makeSetupHook, but not on stdenv. That being said, the only way this patch could break stuff is by stripping something that should not be stripped and that resides outside of `lib lib32 lib64 libexec bin sbin`.

NB: This triggers a mass-rebuild.
Fixes #14821, #14822, #14823, #14824.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/15087
base-commit: 42f46936bbc83438011fa0d96013f92fd7fec6c4
