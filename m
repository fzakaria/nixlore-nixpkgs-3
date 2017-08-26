From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Turn boot.kernelParams into an attribute set
Date: Sat, 26 Aug 2017 17:09:49 +0000
Message-ID: <28593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28593
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Note that this pull request is only a suggestion, currently untested and requires discussion, please do not merge it!**

This fixes #28277 and also its subsequent pull request #28392.

The problem with #28392 was that it has simply sorted the list of `boot.kernelParams` within its apply function by converting it into an attrset and back to a list. This had the disadvantage, that it's no longer possible to include store paths in parameter values and it also didn't allow items to be ordered, which breaks passing arguments to init by separating them with `--`.

In order to address #28277 properly, we turn `boot.kernelParams` into an attribute set in addition with a `coercedTo` type for backwards-compatibility with the list of strings that we had so far.

Being an attrset this allows us to deduplicate and sort the kernel parameters in a more meaningful way and gives us an error whenever a value is defined twice as well as an option to use priorities to override existing values.

For example if we want to set `console=tty0` while already defined in another module, we can simply do so like this:

```nix
{ lib, ... }: {
  boot.kernelParams.console = lib.mkForce "tty0";
}
```

To support passing arguments to init we now have another option called `boot.initArgs`, which will be unordered to support custom init systems and also added to the kernel parameters separated by `--`.

Cc: @volth, @edolstra
Fixes: #28277

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28593
base-commit: 88c16a63c6e4355f1e7f78e1727f19a1c8eabee0
