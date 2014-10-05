From: "christianlask" <christianlask@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] stumpwm: update and refactoring
Date: Sun, 05 Oct 2014 14:05:40 +0000
Message-ID: <4387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4387
X-GitHub-Login: christianlask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This commit updates the stumpwm to version 0.9.8. Futhermore, it
refactors the expression quite a lot:
- stumpwm has been moved from lisp modules to window-managers.
- stumpwm has been added to the window managers NixOS knows about, this
  enables the user to add stumpwm as a default window manager in his
  NixOS configuration like with Xmonad or i3.
- the package has been split into stumpwm and stumpwmContrib. This is
  due to the fact that development of stumpwm and its extension modules
  has been split into two repositories. As of today, the release is the
  last one before this split. This split into two packages only reflect
  those upcoming upstream changes already.

It is planned to make the addition of the extension modules voluntarily,
like with Xmonads option "enableContribAndExtras". Furthermore it might
be possible to add an option to compile stumpwm with clisp instead of
sbcl.

Since I would take over maintainership of this package by this pull request, I would be interested especially in comments of the current maintainer @7c6f434c ;)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4387
base-commit: e657a596b1a65536538994e791ab8a6e3caa0c09
