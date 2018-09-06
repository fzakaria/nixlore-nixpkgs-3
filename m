From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Manual: document the canonical files in `/nix-support`
Date: Thu, 06 Sep 2018 10:12:23 +0000
Message-ID: <46141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46141
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nix(pkgs) uses the canonical directory `/nix-support` inside store paths to propagate some specific information to runtime users of a store path.
There’s a few well-defined files that the `nix` tool has built-in support for, other files are for `hydra`.

In order to better support third-party tooling, at least some of these should be documented and officially supported (e.g. with a deprecation phase).

From searching my store I see these paths:

```
$ find /nix/store -path "*nix-support*" | sed 's/^.*nix-support\(.*\)$/\1/' \
    | sort | uniq --count | sort --numeric-sort --reverse

   4750 /propagated-build-inputs
    557 /propagated-native-build-inputs
    308 /setup-hook
    303 /propagated-user-env-packages
     62 /propagated-target-target-deps
     31 /orig-libc
     31 /dynamic-linker
     31 /add-flags.sh
     30 /orig-libc-dev
     30 /add-hardening.sh
     26 .patch
     21 /utils.bash
     19 /orig-cc
     19 /libc-cflags
     19 /cc-ldflags
     19 /cc-cflags
     17 /hydra-build-products
     14 /libc-ldflags-before
     14 /libc-ldflags
     12 /orig-bintools
     10 /utils.sh
      8 /depends
      6 /wrapper-flags
      2 /dont-strip-getconf
      1 /system
      1 /hydra-release-name
```

The first five should be documented in a manual. Open question: which one?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46141
