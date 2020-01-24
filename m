From: "Legogris" <Legogris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: displaylink / evdi still broken?
Date: Fri, 24 Jan 2020 04:17:18 +0000
Message-ID: <78403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78403
X-GitHub-Login: Legogris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am unable to get ASUS MB16AC over USB working.

When I boot with it plugged in, GDM crashes with segfaults in X.

If I then restart `display-manager.service`, GDM starts but the display is dead.

Replugging it:

```
$ uname -a
Linux strength 5.2.0 #1-NixOS SMP Sun Jul 7 22:41:56 UTC 2019 x86_64 GNU/Linux

$ sudo journalctl -f

Jan 24 13:02:03 strength sudo[3446]: pam_unix(sudo:session): session opened for user root by (uid=0)
Jan 24 13:02:13 strength kernel: usb 3-2.1.3: new high-speed USB device number 11 using xhci_hcd
Jan 24 13:02:13 strength kernel: usb 3-2.1.3: New USB device found, idVendor=0bda, idProduct=5412, bcdDevice= 1.25
Jan 24 13:02:13 strength kernel: usb 3-2.1.3: New USB device strings: Mfr=1, Product=2, SerialNumber=0
Jan 24 13:02:13 strength kernel: usb 3-2.1.3: Product: 4-Port USB 2.0 Hub
Jan 24 13:02:13 strength kernel: usb 3-2.1.3: Manufacturer: Generic
Jan 24 13:02:13 strength kernel: hub 3-2.1.3:1.0: USB hub found
Jan 24 13:02:13 strength kernel: hub 3-2.1.3:1.0: 2 ports detected
Jan 24 13:02:13 strength boltd[1092]: probing: started [1000]
Jan 24 13:02:14 strength kernel: usb 3-2.1.3.1: new full-speed USB device number 12 using xhci_hcd
Jan 24 13:02:14 strength kernel: usb 3-2.1.3.1: not running at top speed; connect to a high speed hub
Jan 24 13:02:14 strength kernel: usb 3-2.1.3.1: New USB device found, idVendor=0bda, idProduct=5400, bcdDevice= 0.09
Jan 24 13:02:14 strength kernel: usb 3-2.1.3.1: New USB device strings: Mfr=17, Product=18, SerialNumber=19
Jan 24 13:02:14 strength kernel: usb 3-2.1.3.1: Product: BillBoard Device
Jan 24 13:02:14 strength kernel: usb 3-2.1.3.1: Manufacturer: Realtek
Jan 24 13:02:14 strength kernel: usb 3-2.1.3.1: SerialNumber: 123456789ABCDEFGH
Jan 24 13:02:15 strength .geoclue-wrappe[2643]: Service not used for 60 seconds. Shutting down..
Jan 24 13:02:15 strength systemd[1]: geoclue.service: Succeeded.
Jan 24 13:02:16 strength boltd[1092]: probing: timeout, done: [2527367] (2000000)
Jan 24 13:02:19 strength kernel: usb 3-2.1.3.2: new high-speed USB device number 13 using xhci_hcd
Jan 24 13:02:19 strength kernel: usb 3-2.1.3.2: New USB device found, idVendor=17e9, idProduct=4300, bcdDevice=72.51
Jan 24 13:02:19 strength kernel: usb 3-2.1.3.2: New USB device strings: Mfr=1, Product=2, SerialNumber=3
Jan 24 13:02:19 strength kernel: usb 3-2.1.3.2: Product: MB16AC
Jan 24 13:02:19 strength kernel: usb 3-2.1.3.2: Manufacturer: DisplayLink
Jan 24 13:02:19 strength kernel: usb 3-2.1.3.2: SerialNumber: 8217322H9LMTF210278
Jan 24 13:02:19 strength mtp-probe[3636]: checking bus 3, device 13: "/sys/devices/pci0000:00/0000:00:1c.4/0000:04:00.0/0000:05:01.0/0000:07:00.0/0000:08:02.0/0000:09:00.0/usb3/3-2/3-2.1/3-2.1.3/3-2.1.3.2"
Jan 24 13:02:19 strength mtp-probe[3636]: bus: 3, device: 13 was not an MTP device
Jan 24 13:02:19 strength boltd[1092]: probing: started [1000]
Jan 24 13:02:19 strength systemd[1]: Starting DisplayLink Manager Service...
Jan 24 13:02:19 strength systemd[1]: Started DisplayLink Manager Service.
Jan 24 13:02:19 strength mtp-probe[3664]: checking bus 3, device 13: "/sys/devices/pci0000:00/0000:00:1c.4/0000:04:00.0/0000:05:01.0/0000:07:00.0/0000:08:02.0/0000:09:00.0/usb3/3-2/3-2.1/3-2.1.3/3-2.1.3.2"
Jan 24 13:02:19 strength mtp-probe[3664]: bus: 3, device: 13 was not an MTP device
Jan 24 13:02:19 strength kernel: evdi: [D] evdi_painter_connect:629 (dev=-1) Process is trying to connect
Jan 24 13:02:19 strength kernel: evdi: [I] Task 3671 (DesktopManagerE) of process 3663 (.DisplayLinkMan)
Jan 24 13:02:19 strength kernel: evdi: [D] evdi_painter_connect:679 (dev=1) Connected with 00000000cc4ccba2
Jan 24 13:02:19 strength kernel: evdi: [D] evdi_detect:92 (dev=1) poll connector state: connected
Jan 24 13:02:19 strength /nix/store/l6v993yi2i8w2f2h6nvk6ixmgj9l7lrn-gdm-3.32.0/libexec/gdm-x-session[2824]: (II) modeset(0): EDID vendor "LGD", prod id 1419
Jan 24 13:02:19 strength /nix/store/l6v993yi2i8w2f2h6nvk6ixmgj9l7lrn-gdm-3.32.0/libexec/gdm-x-session[2824]: (II) modeset(0): Printing DDC gathered Modelines:
Jan 24 13:02:19 strength /nix/store/l6v993yi2i8w2f2h6nvk6ixmgj9l7lrn-gdm-3.32.0/libexec/gdm-x-session[2824]: (II) modeset(0): Modeline "2560x1440"x0.0  241.69  2560 2608 2640 2720  1440 1450 1455 1481 +hsync -vsync (88.9 kHz eP)
Jan 24 13:02:19 strength /nix/store/l6v993yi2i8w2f2h6nvk6ixmgj9l7lrn-gdm-3.32.0/libexec/gdm-x-session[2824]: (--) modeset(0): HDMI max TMDS frequency 300000KHz
Jan 24 13:02:19 strength kernel: evdi: [D] evdi_detect:92 (dev=1) poll connector state: connected
Jan 24 13:02:19 strength kernel: evdi: [D] evdi_painter_get_edid_copy:230 (dev=1) EDID valid
Jan 24 13:02:19 strength kernel: evdi: [D] evdi_detect:92 (dev=1) poll connector state: connected
Jan 24 13:02:19 strength kernel: evdi: [D] evdi_painter_get_edid_copy:230 (dev=1) EDID valid


$ dmesg

  526.619553] usb 1-1: new high-speed USB device number 8 using xhci_hcd
[  526.762851] usb 1-1: New USB device found, idVendor=0bda, idProduct=5412, bcdDevice= 1.25
[  526.762858] usb 1-1: New USB device strings: Mfr=1, Product=2, SerialNumber=0
[  526.762861] usb 1-1: Product: 4-Port USB 2.0 Hub
[  526.762864] usb 1-1: Manufacturer: Generic
[  526.764649] hub 1-1:1.0: USB hub found
[  526.765617] hub 1-1:1.0: 2 ports detected
[  527.053316] usb 1-1.1: new full-speed USB device number 9 using xhci_hcd
[  527.169922] usb 1-1.1: not running at top speed; connect to a high speed hub
[  527.178615] usb 1-1.1: New USB device found, idVendor=0bda, idProduct=5400, bcdDevice= 0.09
[  527.178621] usb 1-1.1: New USB device strings: Mfr=17, Product=18, SerialNumber=19
[  527.178624] usb 1-1.1: Product: BillBoard Device
[  527.178627] usb 1-1.1: Manufacturer: Realtek
[  527.178629] usb 1-1.1: SerialNumber: 123456789ABCDEFGH
[  531.910546] usb 1-1.2: new high-speed USB device number 10 using xhci_hcd
[  531.999683] usb 1-1.2: New USB device found, idVendor=17e9, idProduct=4300, bcdDevice=72.51
[  531.999689] usb 1-1.2: New USB device strings: Mfr=1, Product=2, SerialNumber=3
[  531.999693] usb 1-1.2: Product: MB16AC
[  531.999696] usb 1-1.2: Manufacturer: DisplayLink
[  531.999699] usb 1-1.2: SerialNumber: 8217322H9LMTF210278
[  532.429919] evdi: [D] evdi_painter_connect:629 (dev=-1) Process is trying to connect
[  532.429926] evdi: [I] Task 4955 (DesktopManagerE) of process 4947 (.DisplayLinkMan)
[  532.429935] evdi: [D] evdi_painter_connect:679 (dev=1) Connected with 00000000792a8f50
[  532.429942] evdi: [D] evdi_detect:92 (dev=1) poll connector state: connected
[  532.828655] evdi: [D] evdi_detect:92 (dev=1) poll connector state: connected
[  532.828662] evdi: [D] evdi_painter_get_edid_copy:230 (dev=1) EDID valid
[  532.828928] evdi: [D] evdi_detect:92 (dev=1) poll connector state: connected
[  532.828929] evdi: [D] evdi_painter_get_edid_copy:230 (dev=1) EDID valid
```

Relevant parts of `configuration.nix`:

```
let
  unstable = import
    (fetchTarball
      https://github.com/NixOS/nixpkgs-channels/archive/nixpkgs-unstable.tar.gz) {
        config.allowUnfree = true;
        #config = config.nixpkgs.config; # causes infinite recursion
     };
in
{
  boot.kernelPatches = [ {
      name = "thunderbolt";
      patch = null;
      extraConfig = ''
        THUNDERBOLT y
        HOTPLUG_PCI y
        HOTPLUG_PCI_ACPI y
      '';
    }];
  kernelPackages = let
      linux_sgx_pkg = { fetchurl, buildLinux, ... } @ args:

        buildLinux (args // rec {
          version = "5.2.0";
          modDirVersion = version;

          src = fetchurl {
            url = "https://github.com/torvalds/linux/archive/v5.2.tar.gz";
            sha256 = "16a2a056c16b91c3e4eaf40d2a5a096cfb604f40e2bf925f607cfa095f9e05b4";
          };
          kernelPatches = [ {
            name = "thunderbolt";
            patch = null;
            extraConfig = ''
              THUNDERBOLT y
              HOTPLUG_PCI y
              HOTPLUG_PCI_ACPI y
            '';
          }];
          #extraConfig = ''
          #  INTEL_SGX y
          #'';
          extraMeta.branch = "5.2";
        } // (args.argsOverride or {}));
      linux_sgx = pkgs.callPackage linux_sgx_pkg{};
    in
      pkgs.recurseIntoAttrs (pkgs.linuxPackagesFor linux_sgx);

  nixpkgs.config = {
    packageOverrides = pkgs: {
      displaylink = unstable.displaylink.override {};
    };
    allowUnfree = true;
  };
  services.xserver.videoDrivers = [ "displaylink"  ];
}
```

The log with startup crash is quite lengthy, I will see if I can extract parts and link a gist without sensitive parts.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/78403
