From: "matejc" <matejc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ATI driver trouble
Date: Tue, 02 Jul 2013 19:27:55 +0000
Message-ID: <687.c20369584@nixpkgs.nixlore.dev>
In-Reply-To: <687@nixpkgs.nixlore.dev>
References: <687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/687#issuecomment-20369584
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed this line:

```
hardware.firmware = [ pkgs.radeonR600 pkgs.radeonR700 ];
```

Now with 3.2 kernel I can not set the second monitor to 1920x1080 because the max resolution for all screens combined is now 1600x1600

Kernel 3.4 has the same problem as before.

I finally enabled openssh server on that laptop and reboot it in 3.4 kernel so there I can get current logs, hoping to find some errors.

x-0.log: https://gist.github.com/anonymous/5912264
lightdm.log: https://gist.github.com/anonymous/5912280
dmesg: https://gist.github.com/anonymous/5912296

dmesg is interesting:

```
[   13.875340] [drm] Loading ARUBA Microcode
[   13.876852] ni_cp: Failed to load firmware "radeon/ARUBA_pfp.bin"
[   13.876942] [drm:cayman_startup] *ERROR* Failed to load firmware!
[   13.877016] radeon 0000:00:01.0: disabling GPU acceleration
```
