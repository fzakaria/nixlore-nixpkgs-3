From: "Zimmi48" <Zimmi48@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: SDDM recently broke loging in i3
Date: Thu, 22 Dec 2016 10:50:55 +0000
Message-ID: <21353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21353
X-GitHub-Login: Zimmi48
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When logging in i3 from the SDDM login manager, I get an xterm window instead, with the latest nixos-16.09 channel.

### Steps to reproduce

I was able to reproduce the problem on two different machines:

With the following configuration.nix:

```
{ config, pkgs, ... }:

{
  # Basic hardware and boot-loader config

  # Enable the X11 windowing system.
  services.xserver = {
    enable = true;

    displayManager.sddm.enable = true;
    windowManager.i3.enable = true;
  };

  # Basic user declaration
  };
}
```

With version 16.03.1299.a8e0739 (Emu), everything works fine.
With version 16.09.1324.1dd0fb6 (Flounder), I cannot log in i3 anymore.

To note: on the other machine where I had the same problem I did not save the version number before the upgrade but I'm pretty sure that it was > 16.09 so I think the problem appeared in a recent update of this channel.

Switching to another login manager (LightDM) fixes the problem.

This may be related to #15722 but I'm not too sure about that, plus this issue seem pretty old.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21353
