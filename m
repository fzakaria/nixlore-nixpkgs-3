From: "jcumming" <jcumming@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Virtualbox USB support.
Date: Wed, 10 Apr 2013 18:14:29 +0000
Message-ID: <457.c16191940@nixpkgs.nixlore.dev>
In-Reply-To: <457@nixpkgs.nixlore.dev>
References: <457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/457#issuecomment-16191940
X-GitHub-Login: jcumming
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem is missing udev rules to populate /dev/vboxusb. 

```
diff --git a/modules/programs/virtualbox.nix b/modules/programs/virtualbox.nix
index a7c41d9..fd9431f 100644
--- a/modules/programs/virtualbox.nix
+++ b/modules/programs/virtualbox.nix
@@ -15,6 +15,8 @@ let virtualbox = config.boot.kernelPackages.virtualbox; in
     ''
       KERNEL=="vboxdrv",    OWNER="root", GROUP="vboxusers", MODE="0660", TAG+="systemd"
       KERNEL=="vboxnetctl", OWNER="root", GROUP="root",      MODE="0600", TAG+="systemd"
+      SUBSYSTEM=="usb_device", ATTR{devnum}=="?*", ATTR{busnum}=="?*",SYMLINK+="vboxusb/$attr{busnum}/$attr{devnum}", GROUP="vboxusers"
+      SUBSYSTEM=="usb", ENV{DEVTYPE}=="usb_device", ATTR{devnum}=="?*", ATTR{busnum}=="?*",SYMLINK+="vboxusb/$attr{busnum}/$attr{devnum}", GROUP="vboxusers"
     '';

   # Since we lack the right setuid binaries, set up a host-only network by default.
```

I'll post a pull request when I unfubar my dev machine.
