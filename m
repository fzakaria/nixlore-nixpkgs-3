From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE Wallet is not unlocked with SDDM
Date: Sat, 21 Mar 2020 18:27:11 +0000
Message-ID: <83095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/83095
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

After logging in with SDDM I see the following window:

![kde-wallet](https://user-images.githubusercontent.com/8165792/77233680-54870000-6ba9-11ea-8349-1593efb44d48.png)

Every time. This is annoying and should not happen. Previously, no manual intervention was necessary. This is a regression in 20.03.

**To Reproduce**

Steps to reproduce the behavior:
1. Switch to nixpkgs `b2935fbeceaea0b64df4401545d7c8ea29102120`. Set SDDM as your display manager and plasma5 as your desktop manager. Like so:

```nix
  services.xserver = {
    enable = true;
    layout = "us";
    libinput.enable = true;

    desktopManager = {
      plasma5.enable = true;
    };

    displayManager = {
      sddm.enable = true;
      defaultSession = "plasma5";
    };
  };
```

2. Reboot or I guess just logging out and then logging in again will do.
3. Observe the above-mentioned window.

**Expected behavior**

No manual intervention should be necessary.

**Metadata**

 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.25, NixOS, 20.03.git.b2935fbecea (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre7250_94c93437`
 - channels(mark): `"nixos-18.09.2337.5d972dd2c94"`
 - channels(root): `"nixos-19.03.173651.ca6b6595392"`
 - nixpkgs: `/home/mark/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/83095
