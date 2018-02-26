From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: python2Packages: pathlib2, ipython (as a reverse-dependency) fail to build
Date: Mon, 26 Feb 2018 10:58:49 +0000
Message-ID: <35664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35664
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

On current `master` (formally: `ea299bdca8a88381a9bd6aba232481b0910dff7f`) pathlib2 on Python2 fails the testsuite.

### Steps to reproduce

`nix-build '<nixpkgs>' -A python2Packages.pathlib2`

## Technical details

The testsuite assumes that if `getpwall()` function for enumerating users is provided, it will actually work during the test. The build sandbox doesn't have `/etc/passwd`, so attempting to find a username to test home directory expansion fails.

Some options to fix: disable the testsuite; kill this specific test (via a patch or via replacing the condition «there is `getpwall`» with `False`)

@FRidh which is better? I think I prefer a sed call to replace the condition.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35664
