From: "kirelagin" <kirelagin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: The glibc locale patch breaks `localedef --list` (and possibly other tools)
Date: Wed, 22 Apr 2020 22:44:07 +0000
Message-ID: <85819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85819
X-GitHub-Login: kirelagin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Nixpkgs [patches glibc](https://github.com/NixOS/nixpkgs/blob/c52cc1953c8c8bf55b52820cb808b060c3d3dcf3/pkgs/development/libraries/glibc/nix-locale-archive.patch) to look for the locale archive at `$LOCALE_PATH`. However, this patch is rather rough and only really covers the standard “load locale” code path, resulting in tools for manipulating locales, such as `localedef` to be broken.

**To Reproduce**
Steps to reproduce the behavior:
```text
$ a=$(nix-build '<nixpkgs>' -A glibc)/lib/locale/locale-archive
$ localedef --list-archive $a
^C

$ export LOCALE_ARCHIVE=$a
$ localedef --list-archive $a
C.utf8
```
**Expected behavior**
The first call to `localedef --list-archive` should work. It loops forever instead.

**Additional context**

(Thanks to @zhenyavinogradov for this analysis.)

The patch changes [this line](https://github.com/bminor/glibc/blob/8edc96aa3398b55e635607c9171c02aecdea357f/locale/programs/locarchive.c#L581) in `locarchive.c` to call a custom function that, essentially, ignores `archivefname` (i.e. the argument to `localedef` passed on the command line) and uses `LOCALE_ARCHIVE` instead. Which is already not good, because the argument should override the default archive location. But it gets worse. This function also contains a [weird check](https://github.com/bminor/glibc/blob/8edc96aa3398b55e635607c9171c02aecdea357f/locale/programs/locarchive.c#L638) that the file did not change while it was reading it, and the name of the file in this check (as in a couple of other places around) is not patched, so the check always fails and the function just loops forever.

**Notify maintainers**

cc @edolstra @shlevy

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [ glibc ]
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85819
