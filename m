From: "ivanbrennan" <ivanbrennan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-option intermittently fails
Date: Tue, 28 Jan 2020 13:28:03 +0000
Message-ID: <78705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78705
X-GitHub-Login: ivanbrennan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
The `nixos-option` command occasionally (and infrequently) fails with `syntax error, unexpected ID, expecting '{'`. Re-running the command a second time generally works as expected.
```
$ nixos-option services.xserver
error: syntax error, unexpected ID, expecting '{'
An error occurred while looking for attribute names. Are you sure that 'services.xserver' exists?

$ nixos-option services.xserver
This attribute set contains:
autoRepeatDelay
autoRepeatInterval
...
xrandrHeads
```
I haven't been able to identify a pattern to the occurrences, so this is not easily reproducible.

**To Reproduce**
Steps to reproduce the behavior:
1. Run a nixos-option command, e.g. `nixos-option services.xserver`

**Expected behavior**
Description of the specified option printed to stdout.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.66, NixOS, 19.09pre188690.8746c77a383 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre188690.8746c77a383"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78705
