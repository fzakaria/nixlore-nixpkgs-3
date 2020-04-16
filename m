From: "geekware" <geekware@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Chromium extension that uses native messaging does not work
Date: Thu, 16 Apr 2020 00:53:46 +0000
Message-ID: <85342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85342
X-GitHub-Login: geekware
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
[Plasma Integration](https://chrome.google.com/webstore/detail/plasma-integration/cimiefiiaegbelhefglklhhakcgmhkai) addon in chromium does not work.

After install addon show errors: "**Failed to connect to the main process.**"

"_Verify the installation of the plasma-browser-integration package. The running environment of the Plasma desktop environment must be at least version 5.13._"

"**Specified native messaging host not found.**"

Manually run `plasma-browser-integration-host` from console not help.

**To Reproduce**
Steps to reproduce the behavior:
1.  Add to `configuration.nix`:
```
{ config, pkgs, lib, ... }:

with lib;

{
environment.systemPackages = (with pkgs; [
    chromium
  ]);
  programs.chromium = {
    enable = true;
    extensions = [
      "cimiefiiaegbelhefglklhhakcgmhkai" # Plasma integration
    ];
  };
}
```
2. `nix-channel --update nixos; nixos-rebuild switch`
3. run `chromium`

**Expected behavior**
No errors.

**Additional context**
I found issue #47340 Everything looks like the same problem but in chromium

**Notify maintainers**

**Metadata**
Please run nix-shell -p nix-info --run "nix-info -m" and paste the result.

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.31, NixOS, 20.09pre-git (Nightingale)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/85342
