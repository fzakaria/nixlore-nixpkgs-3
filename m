From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: 19.09 + lightdm + home-manager cannot log in
Date: Mon, 30 Sep 2019 23:24:04 +0000
Message-ID: <70142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70142
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

When I tried 19.09 (https://github.com/Ericson2314/nixos-configuration/commit/4182b732eb1b07cc6fa0070108e75ffa9584a531 should be representative, I am booting from an old nixos generation with that ATM), LightDM no longer had me under the easy-access dropdown list of users. When I logged in by typing my username instead, the login failed, and I couldn't find anything fresh in:

1. `~/.xsesssion-errors`
2. `/var/log/lightdm.log`
3 `journalctl --user <stuff>`

I temporary switched display managers to slim, and that did work. (well my user systemd units seemed a bit messed up, but I am not sure that is releted.)

**To Reproduce**
Steps to reproduce the behavior:
1. NixOS 19.09
2. lightdm as desktop mananger
3. home manager controlled xsession
4. Try to log in

**Expected behavior**
A clear and concise description of what you expected to happen.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**

@matthewbauer thought that perhaps there was some dbus thing was down, and so lightdm neither learned who the list of users was, nor had enough information do the log in.

**Metadata**
Please run `nix run nixpkgs.nix-info -c nix-info -m` and paste the result.

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/70142
