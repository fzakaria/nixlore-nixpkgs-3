From: "ian-ross" <ian-ross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: buildbot broken by pylint upgrade
Date: Thu, 30 Aug 2018 13:05:58 +0000
Message-ID: <45782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45782
X-GitHub-Login: ian-ross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Following [this commit](https://github.com/NixOS/nixpkgs/commit/7f698253346ab5d24e2461ca86aad06a264ff70a) to upgrade `pylint`, `buildbot` no longer builds -- it uses Python 2.7, depends on `pylint`, and the latest `pylint` has `disabled = pythonOlder "3.4"`.

### Steps to reproduce

Try to install the `buildbot` package.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.5-arch1-1-ARCH, Arch Linux, noversion`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(iross): `"nixpkgs-18.09pre149415.8395f9aa85e"`
 - nixpkgs: `/home/iross/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/45782
