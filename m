From: "chekoopa" <chekoopa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't run Xorg on Intel-Nvidia laptop
Date: Thu, 03 Jan 2019 05:07:41 +0000
Message-ID: <53269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53269
X-GitHub-Login: chekoopa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Upgrading to a new laptop, and willing to keep my existing OS I've installed my old drive and tried to regenerate a hardware configuration. Though, I can't even get the X running.

It just blinks black three times and gives up.
Journal has these lines:

(UPDATE: here's a log of display-manager from existing configuration. It has (almost, except of /dev/dri/card0) same errors, as in the journal of live run. https://gist.github.com/chekoopa/c129790d596072c9d43a1b4475a52b63)

``` 
open /dev/dri/card0: No such file or directory
...
modprobe: FATAL: Module fbcon not found in directory [...]
...
VESA(0): V_BIOS address 0x0 out of range
...
Screen(s) found, but none have a usable configuration.
Fatal server error:
no screens found
```

(had to type by hand, copy-paste is impossible now)

Btw, runs on old drive, but has the same X problem, but with different errors:

```
LoadModule: "intel"
Warning: couldn't open module "intel"
UnloadModule: "intel"
Failed to open module "intel" (module does not exist, 0)

(ditto with "fbdev" and "vesa")
```

Old laptop has none of these issues and ran pretty well. The Debian live image runs X perfect with an automatically set resolution.

### Steps to reproduce

 - have a laptop with Intel+NVidia graphic cards, such as [Acer Nitro 5 AN515-52-56Z7](https://www.acer.com/datasheets/2018/4876/AN515-52/NH.Q3MER.003.html)
 - run a fresh graphical live image
 - `systemctl start display-manager`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.91, NixOS, 18.09.1829.0396345b794 (Jellyfish)`
 - ...and else applied to a 18.09 release live image (can't type by hand)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53269
