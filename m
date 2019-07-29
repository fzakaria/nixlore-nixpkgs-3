From: "neilmayhew" <neilmayhew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Thunderbird segfaults on NixOS
Date: Mon, 29 Jul 2019 17:23:30 +0000
Message-ID: <65563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/65563
X-GitHub-Login: neilmayhew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

`thunderbird` (from `thunderbird` or `thunderbird-bin`) segfaults on startup.

**To Reproduce**

From a terminal, or the GUI, run `thunderbird`, eg:

```shellsession
$ thunderbird -ProfileManager -safe-mode
Segmentation fault
```

**Expected behavior**

Doesn't crash.

**Screenshots**

Not applicable.

**Additional context**

I'm running on NixOS from the `unstable-small` channel. I've created a new profile and I'm running TB in safe mode. The segfault doesn't happen until after the first account is created.

Using `gdb` I can see that it's deeply nested inside `libxul` when the crash happens.

This started happening consistently after I did a channel update and `nixos-rebuild`, so I used `git bisect` to find the commit(s) that caused the problem. If I revert these two commits, the problem goes away:

* `90b1197301e` nixos/xdg: add portal option
* `00eef848b29` nixos/doc: fix build

(The second commit is needed only to fix a build failure in the documentation that was introduced by the first commit.)

I have to ~log out or~ reboot for the change to take effect when using `switch` with `nixos-rebuild`.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.134, NixOS, 19.09.git.72e547e (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre186865.6016ec50c3f"`
 - channels(user): `"nixpkgs-19.09pre186574.88d9f776091"`
 - nixpkgs: `~/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/65563
