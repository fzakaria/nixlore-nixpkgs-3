From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: stdenv: `dontFixLibtool = false` deactivates stripping
Date: Wed, 08 Jan 2020 00:15:58 +0000
Message-ID: <77289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/77289
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

Our docs currently state that setting `dontFixLibtool` to `true` will stop fixing libtool related files. While that is true it also does it when the variable is set to `false`. I think this is a bug as it clearly should be possible to write code like `dontFixLibTool = if something then true else false;`.


 https://github.com/NixOS/nixpkgs/blob/ca4dd035fbbb2daa3d0d69e2279937dc8dddcf40/doc/stdenv/stdenv.xml#L864-L874

Looking at the code we are only checking for `-z` aka if the variable is currently not set:
https://github.com/NixOS/nixpkgs/blob/ca4dd035fbbb2daa3d0d69e2279937dc8dddcf40/pkgs/stdenv/generic/setup.sh#L962-L968

**To Reproduce**
Steps to reproduce the behavior:

Set `dontFixLibtool` to `false` or `true` in a derivation and check for `fixing libtool script` output. It should not be there. libtool fixing will only run if you remove that variable entirely.

**Expected behavior**
When the variable is set to `false` the behavior should be equivalent to it being unset.


cc @Ericson2314 @edolstra as you two seem to be the potential authors/maintainers of those lines.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/77289
