From: "redvers" <redvers@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: icu-config package reports wrong location for --incpkgdatafile
Date: Mon, 14 Oct 2019 21:07:25 +0000
Message-ID: <71142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71142
X-GitHub-Login: redvers
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

While attempting to build some software, I have discovered that icu-config --incpkgdatafile returns the wrong location which causes my downstream build to fail.

**To Reproduce**
Steps to reproduce the behavior:

```
[red@apophenia:~/projects/ltfs]$ nix-shell -p icu

[nix-shell:~/projects/ltfs]$ icu-config --incpkgdatafile
/nix/store/vb7zl9wdbmgkkfdkzvklh87lv29mxbds-icu4c-64.2/lib/icu/64.2/pkgdata.inc 

[nix-shell:~/projects/ltfs]$ ls -la /nix/store/vb7zl9wdbmgkkfdkzvklh87lv29mxbds-icu4c-64.2/lib/icu/64.2/pkgdata.inc 
ls: cannot access '/nix/store/vb7zl9wdbmgkkfdkzvklh87lv29mxbds-icu4c-64.2/lib/icu/64.2/pkgdata.inc': No such file or directory
```

**Expected behavior**
Either:
* icu-config --incpkgdatafile should return the correct location.  EG:

```
[nix-shell:~/projects/ltfs]$ ls -la /nix/store/2g1qxnckp2di0bffznas0ncm93m7dw9v-icu4c-64.2-dev/lib/icu/64.2/pkgdata.inc
-r--r--r-- 1 root root 724 Dec 31  1969 /nix/store/2g1qxnckp2di0bffznas0ncm93m7dw9v-icu4c-64.2-dev/lib/icu/64.2/pkgdata.inc
```

or

* File should not have been moved from the known location in $out.

The offending line in the expression:

```
postFixup = ''moveToOutput lib/icu "$dev" '';
```

**Screenshots**
N/A

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.
```
[red@apophenia:~/projects/ltfs]$ nix run nixpkgs.nix-info -c nix-info -m
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.79, NixOS, 20.03.git.dd05027 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(red): `"nixpkgs-20.03pre196811.7818f30cc4b"`
 - channels(root): `"nixos-20.03pre196201.07d4df59626"`
 - nixpkgs: `/home/red/.nix-defexpr/channels/nixpkgs`
```

Maintainer information:

@shlevy notated in the commit that it was to fix a cross-compilation issue.
@raskin is listed as the maintainer.
(EDIT: I should probably check the rest of the flags too to ensure they go to the right place as well)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71142
