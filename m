From: "flosse" <flosse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: running a command in udev rule does not work
Date: Wed, 27 May 2015 22:29:02 +0000
Message-ID: <8026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8026
X-GitHub-Login: flosse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Trying to run `echo` within a udev rule like this:

```
services.udev.extraRules = ''
    SUBSYSTEMS=="usb", ATTRS{idVendor}=="0eef", ATTRS{idProduct}=="0001", RUN+="busybox echo 1040 > /sys/bus/hid/devices/0003\:0EEF\:0001.*/quirks"
    '';
```

tells me `echo is called in udev rules but not installed by udev` :(

What can I do?

I tried to use `busybox` but without success:

```
services.udev.extraRules = ''
   SUBSYSTEMS=="usb", ATTRS{idVendor}=="0eef", ATTRS{idProduct}=="0001", RUN+="busybox echo 1040 > /sys/bus/hid/devices/0003\:0EEF\:0001.*/quirks"
  services.udev.path = [ pkgs.busybox ];
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8026
