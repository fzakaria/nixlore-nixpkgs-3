From: "spinus" <spinus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Usb modeswitch [WIP]
Date: Wed, 23 Mar 2016 01:01:57 +0000
Message-ID: <14133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14133
X-GitHub-Login: spinus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

as there is few issues with USB modems in NixOS I'm trying to fix it by adding udev rules (usb-modeswitch-data). 

As you can see I added missing part of usb-modeswitch package which is udev rules from usb-modeswitch-data package.
I'm not sure how to expose those udev rules to the system. After I install the package (as root), udev rules are not in /etc/udev/rules.d nor /lib/udev/rules.d. Do I need to add nixos "service" or "module" to expose that rules from a package?

Also, maybe will be good to add usb-modeswitch and usb-modeswitch-data as modemmanager dependency so people which install modemmanager have their usb-modems enabled by default?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14133
base-commit: b81400e9602b30d0ee6debfc4fb0b861a704c3a4
