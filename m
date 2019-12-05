From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Xorg does not work out of the box on Intel GMA 3150 graphics
Date: Thu, 05 Dec 2019 03:02:33 +0000
Message-ID: <75014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/75014
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

NixOS 19.09 on a Samsung Chromebook 500C "Alex", installed via https://github.com/nh2/chrubuntu-anyos.

Xorg does not start. `/var/log/X.0.log` shows:

```
(EE) modeset(0): Failed to initialize glamor at ScreenInit() time.
```

### Workaround

Set the option

```nix
services.xserver.videoDrivers = [ "intel" ];
```

### Reason

This fixes the `modesetting` driver breaking the graphics; the (bad) default is

```
services.xserver.videoDrivers = [ "radeon" "cirrus" "vesa" "vmware" "modesetting" ];
```

I found this solution via #61125 from #55520.

### What to do

Can we change NixOS somehow so that on this graphics hardware where `modesetting` doesn't work, we use `intel` instead?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/75014
