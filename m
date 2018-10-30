From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-unstable hasn't updated for 2 weeks
Date: Tue, 30 Oct 2018 20:00:22 +0000
Message-ID: <49384.c434447976@nixpkgs.nixlore.dev>
In-Reply-To: <49384@nixpkgs.nixlore.dev>
References: <49384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49384#issuecomment-434447976
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The debugging backdoor just adds a new virtualized serial port. It shouldn't affect the existing ports in any way. Of course if there is some race condition it could affect timings.

One thing that seems suspicious is that the dmesg timestamp sometimes jumps backwards, e.g in https://hydra.nixos.org/build/83162004 has:
````
machine# [    6.886877] mousedev: PS/2 mouse device common for all mice
machine# [   18.125198] powernow_k8: Power state transitions not supported
machine# [    8.761331] systemd[1]: Found device Virtio network device.
machine# [    8.769515] systemd[1]: Found device /dev/ttyS0.
machine# [   18.151414] EDAC MC: Ver: 3.0.0
machine# [   18.164716] MCE: In-kernel MCE decoding enabled.
machine# [   18.283728] [drm] Found bochs VGA, ID 0xb0c0.
machine# [   18.284843] [drm] Framebuffer size 16384 kB @ 0xfd000000, mmio @ 0xfebd0000.
machine# [    8.916688] systemd[1]: Found device /dev/hvc0.
machine# [    8.922226] systemd[1]: Found device /dev/hvc1.
machine# [   18.304981] [TTM] Zone  kernel: Available graphics memory: 508402 kiB
machine# [   18.306432] [TTM] Initializing pool allocator
machine# [   18.316878] [TTM] Initializing DMA pool allocator
machine# [   23.066463] ppdev: user-space parallel port driver
machine# [   28.684386] fbcon: bochsdrmfb (fb0) is primary device
machine# [   28.755161] Console: switching to colour frame buffer device 128x48
machine# [   28.823769] bochs-drm 0000:00:02.0: fb0: bochsdrmfb frame buffer device
machine# [   28.826605] [drm] Initialized bochs-drm 1.0.0 20130925 for 0000:00:02.0 on minor 0
machine# [   28.884951] input: ImExPS/2 Generic Explorer Mouse as /devices/platform/i8042/serio1/input/input4
machine# [   10.361634] systemd[1]: Started Firewall.
machine# [   10.363826] systemd[1]: Reached target Network (Pre).
machine# [   10.824250] systemd[1]: Started udev Wait for Complete Device Initialization.
machine# [   10.827169] systemd[1]: Reached target System Initialization.
machine# [   10.835099] systemd[1]: Listening on D-Bus System Message Bus Socket.
machine# [   10.854768] systemd[1]: Listening on Nix Daemon Socket.
machine# [   10.885524] systemd[1]: Reached target Sockets.
machine# [   10.908122] n67lgc40cas892bsdb0llz0gkvwa5ljm-unit-script-network-addresses-eth1-start[585]: adding address 192.168.1.1/24... done
machine# [   10.919171] systemd[1]: Reached target Basic System.
machine# [   10.932285] systemd[1]: Starting Address configuration of eth1...
machine# [   10.937313] nscd[612]: 612 monitoring file `/etc/passwd` (1)
machine# [   10.944325] a1zbfqipa1sl4bnnayla17z5p48kxiza-audit-disable[587]: No rules
machine# [   10.950546] systemd[1]: Started NixOS Manual.
machine# [   34.394196] 8021q: 802.1Q VLAN Support v1.8
machine# [   34.395465] 8021q: adding VLAN 0 to HW filter on device eth1
machine# [   10.967222] nscd[612]: 612 monitoring directory `/etc` (2)
machine# [   10.979572] fmik28sp6likfml7gjcqxqaqrhk7s8qk-unit-script-network-link-eth1-start[592]: Configuring link...
machine# [   10.983993] fmik28sp6likfml7gjcqxqaqrhk7s8qk-unit-script-network-link-eth1-start[592]: bringing up interface... done
machine# [   11.508796] systemd[1]: Starting Kernel Auditing...
````

I don't know if that's expected behaviour but maybe we dropping this might affect things:
````
    boot.initrd.postDeviceCommands =
      ''
        # Using acpi_pm as a clock source causes the guest clock to
        # slow down under high host load.  This is usually a bad
        # thing, but for VM tests it should provide a bit more
        # determinism (e.g. if the VM runs at lower speed, then
        # timeouts in the VM should also be delayed).
        echo acpi_pm > /sys/devices/system/clocksource/clocksource0/current_clocksource
      '';
````
