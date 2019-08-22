From: "wizzup" <wizzup@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] [WIP] Add canon lasor printer driver. (CAPT Printer Driver for Linux)
Date: Thu, 22 Aug 2019 10:54:34 +0000
Message-ID: <65069.c523854270@nixpkgs.nixlore.dev>
In-Reply-To: <65069@nixpkgs.nixlore.dev>
References: <65069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65069#issuecomment-523854270
X-GitHub-Login: wizzup
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for late reply,

Thanks to `canon-cups-capt-config-no-fhs.nix`, `ccpdadmin` is now available but I don't have `/dev/usb/lp0`

```
[root@nixos:~]# ccpdadmin 

Usage: 
  ccpdadmin [-p Printer-name -o Printer-dev-path]
  ccpdadmin [-x Remove-Printer-name]


 CUPS_ConfigPath = /etc/cups/
 LOG Path        = None
 UI Port         = 59787

 Entry Num  : Spooler	: Backend	: FIFO path		: Device Path 	: Status 
 ----------------------------------------------------------------------------

```

Adding udev rules ([source](https://forums.gentoo.org/viewtopic-t-355978-start-0.html)) doesn't seem to fix it.
```
  services = {
    openssh.enable = true;
    printing.enable = true;
    
    udev.extraRules = ''
      BUS="usb", KERNEL="lp[0-9]*",   NAME="usb/%k", GROUP="lp"
    '';
  };

```
[root@nixos:~]# lsusb
Bus 001 Device 003: ID 5986:0182 Acer, Inc 
Bus 001 Device 002: ID 04a9:26da Canon, Inc. LBP3010B printer
Bus 001 Device 001: ID 1d6b:0002 Linux Foundation 2.0 root hub
Bus 005 Device 001: ID 1d6b:0001 Linux Foundation 1.1 root hub
Bus 004 Device 001: ID 1d6b:0001 Linux Foundation 1.1 root hub
Bus 003 Device 001: ID 1d6b:0001 Linux Foundation 1.1 root hub
Bus 002 Device 001: ID 1d6b:0001 Linux Foundation 1.1 root hub

[root@nixos:~]# find /dev/ | grep -i usb
/dev/v4l/by-path/pci-0000:00:1d.7-usb-0:4:1.0-video-index0
/dev/v4l/by-path/pci-0000:00:1d.7-usb-0:4:1.0-video-index1
/dev/v4l/by-id/usb-Bison_HP_Webcam-50-video-index0
/dev/v4l/by-id/usb-Bison_HP_Webcam-50-video-index1
/dev/input/by-id/usb-Bison_HP_Webcam-50-event-if00
/dev/input/by-path/pci-0000:00:1d.7-usb-0:4:1.0-event
/dev/bus/usb
/dev/bus/usb/005
/dev/bus/usb/005/001
/dev/bus/usb/004
/dev/bus/usb/004/001
/dev/bus/usb/003
/dev/bus/usb/003/001
/dev/bus/usb/002
/dev/bus/usb/002/001
/dev/bus/usb/001
/dev/bus/usb/001/003
/dev/bus/usb/001/002
/dev/bus/usb/001/001

[root@nixos:~]# find /proc/ | grep -i usb
/proc/irq/16/ehci_hcd:usb1
/proc/irq/16/uhci_hcd:usb2
/proc/irq/17/uhci_hcd:usb3
/proc/irq/18/uhci_hcd:usb4
/proc/irq/19/uhci_hcd:usb5

```
