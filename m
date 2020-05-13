From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: VSCodium desktop file specifies wrong StartupWMClass
Date: Wed, 13 May 2020 20:56:43 +0000
Message-ID: <87768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/87768
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

The desktop file packaged with VSCodium specifies the wrong StartupWMClass

**To Reproduce**

1. Install `nixpkgs.vscodium`
2. Start VSCodium
3. `xprop WM_CLASS`
4. Click on the started application
5. `cat /path/to/profile/share/applications/codium.desktop | grep StartupWMClass`

**Expected behavior**
Step 4 prints `WM_CLASS(STRING) = "vscodium", "VSCodium"`. Therefore step 5 should print one of those strings. But instead, the file contains `StartupWMClass=Codium`.

**Additional context**
Those must match or else the application won't be linked to the .desktop file when started.

**Notify maintainers**
@Synthetica9 @turion

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.6.10-arch1-1, Arch Linux, noversion`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.3`
 - channels: `"home-manager, nixpkgs-20.09pre224962.8fc744839bd"`
 - nixpkgs: `$HOME/.nix-defexpr/channels/nixpkgs`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/87768
