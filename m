From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] haskell generic-builder: Fix package conf handling
Date: Wed, 29 Jan 2020 00:09:22 +0000
Message-ID: <78738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78738
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Previously the package conf files were handled without paying attention to the fact that it's pretty-printed output. One problem was discovered with GHC 8.8.1 on Darwin, where the dynamic-library-dirs first field seems to have increased in length, meaning while before it was

```
dynamic-library-dirs: some-small-directory-name
                      some-more-directories
```

Now it is

```
dynamic-library-dirs:
    some-larger-directory-name
    some-more-directories
```

Which breaks the code installed for https://github.com/NixOS/nixpkgs/pull/25537 because it assumed the former format, resulting in the reoccurence of the bug in https://github.com/NixOS/nixpkgs/issues/22810, see https://github.com/Infinisil/all-hies/issues/43

This commit fixes this by unprettifying the package conf files before
processing them. This also gets rid of a nasty sed expression previously used to do this conf format juggling

The only change of behavior is that whereas previously above line would be changed to

```
dynamic-library-dirs: $out/lib/links
                      some-more-directories
```

it now is changed to (`some-more-directories` isn't present anymore)
```
dynamic-library-dirs: $out/lib/links
```

But this isn't a problem because all `.dylib`'s in those directories will have been symlinked into `$out/lib/links` anyways.

Ping @peti @copumpkin @Ericson2314 @LnL7 @shlevy 

###### Things done

- [x] Confirmed that this fixes https://github.com/Infinisil/all-hies/issues/43 (currently compiling on my mac) (which is also a good confirmation that nothing broke, because this includes dozens of dependencies).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/78738
base-commit: 6d068993b5fa0eb2768ce33278fbba8bbde749cf
