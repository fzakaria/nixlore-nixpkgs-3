From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: m4 doesn't work under WSL
Date: Fri, 18 Aug 2017 07:30:16 +0000
Message-ID: <28365@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28365
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

While building a system using nixops on on Windows through WSL I ran into the following error:

```
localedef: ../sysdeps/unix/sysv/linux/spawni.c:360: __spawnix: Assertion `ec >= 0' failed.
```

This is a problem with WSL that doesn't support a specific kernel call that is being used in glibc and in turn m4 (see https://github.com/Microsoft/BashOnWindows/issues/1878).

Commit [e05b877b63dce73ff6d38b1feab337e2ffb89778](https://sourceware.org/git/?p=glibc.git;a=blobdiff;f=ChangeLog;h=e05b877b63dce73ff6d38b1feab337e2ffb89778;hp=88ea4b1ed1d47c1310ce87eb7068aa59722b5cc6;hb=4b4d4056bb1;hpb=8d3bd947483f50b57aee7c35c07dc1927d6e8a27) in glibc needs to be reverted to work around this problem.

I presume this isn't a patch that people want to rebuild their system for, so I'm wondering what the best practice is to do a hotfix without rebuilding all packages. I found an [issue about security patches](https://github.com/NixOS/nix/issues/614), for which the solution comes close ([replacing a dependency for a single package](https://github.com/NixOS/nixpkgs/blob/master/pkgs/build-support/replace-dependency.nix)), but I'd like to replace glibc system-wide. Is that possible?

### Steps to reproduce

Use nixops to build a system and m4 is being used.

## Technical details

* System: Windows 10
* Nix version: 1.11.9
* Nixpkgs version: 17.09pre107131.c882b967c1
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/28365
