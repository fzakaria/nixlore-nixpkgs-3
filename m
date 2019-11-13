From: "mdedetrich" <mdedetrich@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Set XDG_CONFIG_HOME to ~/.config for Intellij
Date: Wed, 13 Nov 2019 01:23:48 +0000
Message-ID: <73318@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73318
X-GitHub-Login: mdedetrich
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When using Intellij with Shell Integration plus a custom shell (in this case fish) it tries to read the `fish.config` from an invalid location

This is caused when the `XSG_CONFIG_HOME` environment variable isn't set to the correct location, i.e. `~/.config` when Intellij is launched

**To Reproduce**
Steps to reproduce the behavior:
1. Install intellij-idea community or ultimate edition
2. Set up fish shell using `users.users.<USER>.shell = pkgs.fish`
3. Set Tools -> Terminal -> Shell Path to `/run/current-system/sw/bin/fish` Make sure the `Shell Integration` is also set to ticked.
4. Open up the terminal pane on the bottom

**Expected behavior**
Intellij loads the fish shell fine.

**Screenshots**
![Screenshot_20191113_021345](https://user-images.githubusercontent.com/2337269/68724275-4bfb3900-05bb-11ea-94a9-107fb1e2e343.png)

**Additional context**
https://youtrack.jetbrains.com/issue/IDEA-169111#focus=streamItem-27-2518787.0-0
https://github.com/JetBrains/intellij-community/blob/c688ccd11b1868cee161e282ca16ed7e2aff6fd0/plugins/terminal/src/org/jetbrains/plugins/terminal/LocalTerminalDirectRunner.java#L289-L299
https://github.com/fish-shell/fish-shell/issues/3988

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.3.8, NixOS, 20.03pre200231.7827d3f4497 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.1`
 - channels(root): `"nixos-20.03pre200231.7827d3f4497"`
 - channels(mdedetrich): `"nixpkgs-20.03pre201329.f1682a7f126"`
 - nixpkgs: `/home/mdedetrich/.nix-defexpr/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: [idea-community-2019.2.3, idea-ultimate-2019.2.3]
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/73318
