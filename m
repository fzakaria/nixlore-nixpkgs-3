From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/27] [RFC/WIP] multiple-outputs: Change the order of outputs to have binaries in the primary output
Date: Sat, 16 Apr 2016 20:58:44 +0000
Message-ID: <14766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14766
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This series reorders the outputs of each multiple-output splitted package in nixpkgs to have the output that is installed into the user environment be the first one (though I made a single exception: `glibc` has its libraries first to keep usages like `${stdenv.cc.libc}/lib/ld-linux-x86-64.so.2` working). Previously the `dev` output was typically the primary one, although there were some exceptions like the kernel package. To accommodate this, `mkDerivation` was changed to use the `dev` output by default in packages passed to `buildInputs` and friends.

The rationale for doing this is to avoid breakage to users' scripts and systemd services that reference binaries like `${pkgs.perl}/bin/perl` (e.g. https://github.com/NixOS/nixos-org-configurations/blob/master/delft/common.nix#L62). Currently, those usages will just silently produce a nonsensical path, which IMHO is a significant regression to the pre-multiple-outputs state. 

Also this should fix some of our in-tree systemd units which suffer from the same issue and avoid the need for changes like https://github.com/NixOS/nixpkgs/pull/14150/commits/3e38a712dae34d53c823556bd26e8d2d896b1ff6

As a part of doing this, I manually eyeballed all usages of `${pkgs.multiout-package}` . I collected this list of packages where the implicit `dev` is currently incorrectly used in place of the correct output: https://github.com/dezgeg/nixpkgs/commits/bad-multiout-refs. So this PR fixes some of them as a side-effect (though not all, there are other things wrong as well).

Note: I'm still compiling most of this (at least `stdenv` builds...). It's certainly possible that `chooseDevOutputs` needs to be used in more places...

cc @edolstra @vcunat @ttuegel @joachifm @lethalman

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14766
base-commit: b74793bd1c458fec6e2dfc57d83ca1f33ac0f736
