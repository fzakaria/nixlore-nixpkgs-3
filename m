From: "NeQuissimus" <NeQuissimus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mesa: some drivers have problems with llvm-3.7
Date: Fri, 11 Dec 2015 16:45:19 +0000
Message-ID: <11467.c163987032@nixpkgs.nixlore.dev>
In-Reply-To: <11467@nixpkgs.nixlore.dev>
References: <11467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11467#issuecomment-163987032
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman 

I just updated with 146784f835a6cadc65812c5adf76533c18e5be61 master.
My VirtualBox VM works fine after multiple reboots. (also worked after the first, just rebooted a bunch of times to see if it is consistent)

```
~> systemctl --version
systemd 228
+PAM -AUDIT -SELINUX +IMA -APPARMOR -SMACK -SYSVINIT +UTMP -LIBCRYPTSETUP +GCRYPT -GNUTLS +ACL +XZ -LZ4 +SECCOMP +BLKID -ELFUTILS +KMOD -IDN
```

Immediately after reboot:

```
~> systemctl status dev-vboxguest.device
● dev-vboxguest.device - /dev/vboxguest
   Follow: unit currently follows state of sys-devices-virtual-misc-vboxguest.device
   Loaded: loaded
   Active: active (plugged) since Fri 2015-12-11 16:41:40 UTC; 49s ago
   Device: /sys/devices/virtual/misc/vboxguest

Dec 11 16:41:40 nixie systemd[1]: Found device /dev/vboxguest.
```

```
~> systemctl status virtualbox
● virtualbox.service - VirtualBox Guest Services
   Loaded: loaded (/nix/store/mmmyjfv4ahvz32bsh4ic28mb6m1kh77i-unit-virtualbox.service/virtualbox.service; bad; vendor preset: enabled)
   Active: active (running) since Fri 2015-12-11 16:46:47 UTC; 21s ago
 Main PID: 476 (VBoxService)
   CGroup: /system.slice/virtualbox.service
           └─476 VBoxService --foreground

Dec 11 16:46:47 nixie systemd[1]: Started VirtualBox Guest Services.
Dec 11 16:46:48 nixie VBoxService[476]: VBoxService 5.0.10 r104061 (verbosit...g
Dec 11 16:46:48 nixie VBoxService[476]: 00:00:00.002397 main     Log opened ...Z
Dec 11 16:46:48 nixie VBoxService[476]: 00:00:00.003337 main     OS Product:...x
Dec 11 16:46:48 nixie VBoxService[476]: 00:00:00.003531 main     OS Release:...0
Dec 11 16:46:48 nixie VBoxService[476]: 00:00:00.003584 main     OS Version:...0
Dec 11 16:46:48 nixie VBoxService[476]: 00:00:00.003621 main     Executable:...e
Dec 11 16:46:48 nixie VBoxService[476]: 00:00:00.003624 main     Process ID: 476
Dec 11 16:46:48 nixie VBoxService[476]: 00:00:00.003626 main     Package typ...C
Dec 11 16:46:48 nixie VBoxService[476]: 00:00:00.008650 main     5.0.10 r104...0
Hint: Some lines were ellipsized, use -l to show in full.
```

services section in my `configuration.nix`:

```
services = {
    xserver = {
      enable = true;
      defaultDepth = 24;
      videoDriver = "virtualbox";
      exportConfiguration = true;
      autorun = true;
      monitorSection = ''ModeLine "1920x1080" 146.00 1920 2048 2248 2576 1080 1083 1088 1120 -hsync +vsync'';
      resolutions = [ {x = 1920; y = 1080;} ];
      windowManager.awesome.enable = true;
      desktopManager.xterm.enable = false;
      displayManager.slim.enable = true;
    };

    openssh = {
      enable = true;
      passwordAuthentication = false;
      permitRootLogin = "no";
    };

    nscd.enable = false;
  };
```
