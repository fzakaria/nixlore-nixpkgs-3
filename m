From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Change the order of locale archive search path
Date: Wed, 22 Apr 2020 22:54:51 +0000
Message-ID: <85823@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85823
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Nixpkgs [patches glibc](https://github.com/NixOS/nixpkgs/blob/c52cc1953c8c8bf55b52820cb808b060c3d3dcf3/pkgs/development/libraries/glibc/nix-locale-archive.patch) to look for the locale archive at $LOCALE_PATH. To be more precise, the lookup order is the following:

1. `LOCALE_ARCHIVE_<version>`
2. `LOCALE_ARCHIVE`
3. `$out/lib/locale/locale-archive` (next to `libc.so`)
4. `/usr/lib/locale/locale-archive`

If a program is compiled using Nix and then runs on non-NixOS, it is possible that `$LOCALE_ARCHIVE` will be unset. It is also very likely in this case that the standard path (the last one) will contain a good locale archive, however, instead of using it, `glibc` will use the third entry in the list, which is a special locale archive, that contains only one locale: `C.utf8`, which is, likely, not what the user has configured, and `glibc` will fallback to `POSIX`.

The third entry in the list sounds like an okay fallback choice, but wouldn’t it be better to try it only as _the last_ resort?

**To Reproduce**
Steps to reproduce the behaviour:
1. Write some Haskell code that relies on locales.
2. Build it with `stack` with Nix intergration enabled. The program gets linked to `glibc` from nixpkgs.
3. Run the program outside of `nix-shell` with `LOCALE_ARCHIVE` unset.

The program will work mostly fine, but it will use the locale archive number 3 from the list at the top, so won’t have any locale support, even though there is a perfectly valid locale archive at the standard location.

**Expected behavior**

If would be better if it used `/usr/lib/locale/locale-archive`.

**Notify maintainers**

cc @edolstra @shlevy

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [ glibc ]
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85823
