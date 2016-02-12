From: "adz21c" <adz21c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam Controller unable to pair
Date: Fri, 12 Feb 2016 00:48:42 +0000
Message-ID: <10646.c183131248@nixpkgs.nixlore.dev>
In-Reply-To: <10646@nixpkgs.nixlore.dev>
References: <10646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10646#issuecomment-183131248
X-GitHub-Login: adz21c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Right, I think I've found the last piece of the puzzle, but it doesn't explain why `udevadm trigger` works.

The problem is when using `services.udev.extraRules` the rule file is prefixed with 10, which means it's one of the first set of rules to be executed. Rules defined in systemd then override the permissions rule which gave the impression nothing has happened. I've added the below to my nix config and it seems to have done the trick (note I found an extra rule and alternative rule for systemd on the Gentoo wiki - https://wiki.gentoo.org/wiki/Steam_Controller).

```
environment.systemPackages = with pkgs; [
  pkgs.steamcontroller-udev-rules
];

nixpkgs.config.packageOverrides = pkgs: {
  steamcontroller-udev-rules = pkgs.writeTextFile {
    name = "steamcontroller-udev-rules";
    text = ''
      # This rule is needed for basic functionality of the controller in
      # Steam and keyboard/mouse emulation
      SUBSYSTEM=="usb", ATTRS{idVendor}=="28de", MODE="0666"

      # This rule is necessary for gamepad emulation; make sure you
      # replace 'pgriffais' with the username of the user that runs Steam
      KERNEL=="uinput", MODE="0660", GROUP="wheel", OPTIONS+="static_node=uinput"
      # systemd option not yet tested
      #KERNEL=="uinput", SUBSYSTEM=="misc", TAG+="uaccess", TAG+="udev-acl"

      # HTC Vive HID Sensor naming and permissioning
      KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{idVendor}=="0bb4", ATTRS{idProduct}=="2c87", MODE="0666"
    '';
    destination = "/etc/udev/rules.d/99-steamcontroller.rules";
  };
};

services.udev.packages = [ pkgs.steamcontroller-udev-rules ];
```

It is also worth noting (although I am unsure if it makes a difference) that when looking at the `udevadm monitor` output that the 4.3 kernel seems to introduce extra events/devices/attributes/whatever than with the 3.x kernel, so I've added `boot.kernelPackages = pkgs.linuxPackages_latest;` as well. The additional output is below.

```
KERNEL[6040.944286] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.0/0003:28DE:1142.005E/input/input39/input39::numlock (leds)
KERNEL[6040.944302] change   /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.0/0003:28DE:1142.005E/input/input39/input39::numlock (leds)
KERNEL[6040.944307] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.0/0003:28DE:1142.005E/input/input39/input39::capslock (leds)
KERNEL[6040.944312] change   /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.0/0003:28DE:1142.005E/input/input39/input39::capslock (leds)
KERNEL[6040.944317] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.0/0003:28DE:1142.005E/input/input39/input39::scrolllock (leds)
KERNEL[6040.944321] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.0/0003:28DE:1142.005E/input/input39/input39::compose (leds)
KERNEL[6040.944325] add      /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.0/0003:28DE:1142.005E/input/input39/input39::kana (leds)
KERNEL[6040.944330] change   /devices/pci0000:00/0000:00:14.0/usb3/3-1/3-1:1.0/0003:28DE:1142.005E/input/input39/input39::kana (leds)
```

I think the take away from this is the steam package wants a udev rules file with an appropriately high prefix and `services.udev.extraRules` either wants a higher prefix or to take the prefix as an option or take an array of rule files specifying content and name in order to be useful (my opinion that is :)).

If anyone is interested how I tracked this down I executed `udevadm test /devices/pci0000:00/0000:00:14.0/usb3/3-1` and amongst the noise of information noticed the below lines of interest

```
$ sudo udevadm test /devices/pci0000:00/0000:00:14.0/usb3/3-1
calling: test
version 217
...
Reading rules file: /nix/store/svz0hjd6in3kdapyazhfygqiq85rvb70-udev-rules/10-local.rules
...
Reading rules file: /nix/store/vnzbil4i5m75jka0hq1145msf511vyiv-systemd-217/lib/udev/rules.d/50-udev-default.rules
...
MODE 0666 /nix/store/svz0hjd6in3kdapyazhfygqiq85rvb70-udev-rules/10-local.rules:19
...
MODE 0664 /nix/store/vnzbil4i5m75jka0hq1145msf511vyiv-systemd-217/lib/udev/rules.d/50-udev-default.rules:38
...
```
