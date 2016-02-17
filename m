From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/20] OctoPrint and plugins and support for M3D Micro 3D-printer
Date: Wed, 17 Feb 2016 14:00:23 +0000
Message-ID: <13069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13069
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This adds OctoPrint 3D-printing spooler with several plugins, namely M3D-Fio to support M3D Micro printer.Configurations for various other printers will differ, but usually you will need to add an udev rule and maybe package another plugin.

My udev rule for M3D Micro:

```
ACTION=="add", SUBSYSTEMS=="usb", ATTRS{idVendor}=="03eb", ATTRS{idProduct}=="2404",  MODE="0660", GROUP="octoprint", ENV{ID_MM_DEVICE_IGNORE}="1"
```

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13069
base-commit: 18c3420579b641bfbf8e69651c7268f7866327a5
