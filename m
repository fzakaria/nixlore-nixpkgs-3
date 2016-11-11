From: "ayyess" <ayyess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing a device specified in a fileSystem entry will crash the system
Date: Fri, 11 Nov 2016 23:43:37 +0000
Message-ID: <20353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20353
X-GitHub-Login: ayyess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixos-generate-config` can add devices to `hardware-configuration.nix` that may not be available every boot.

``` nix
fileSystems."/mnt" =
    { device = "/dev/missing";
    };
```

After booting, the system doesn't start the display-manager and instead shows a tty login. Eventually services are stopped and the system drops to emergency mode.

related:
https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=743265

Should `nixos-generate-config` add `nofail` as an option to non-essential\* filesystems or show a warning?


*non-essential being mounts in `/mnt`, `/media`, etc.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20353
