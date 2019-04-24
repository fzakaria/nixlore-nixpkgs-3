From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kernel oops with 4.19.36 at boot
Date: Wed, 24 Apr 2019 17:13:12 +0000
Message-ID: <60126.c486338069@nixpkgs.nixlore.dev>
In-Reply-To: <60126@nixpkgs.nixlore.dev>
References: <60126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/60126#issuecomment-486338069
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe related: https://github.com/NixOS/nixpkgs/issues/60158

Might be related to this commit in linux 4.19.36:
https://cdn.kernel.org/pub/linux/kernel/v4.x/ChangeLog-4.19.36
```
commit 8e271100efa63ef6dc13c22e68c91260d4c83614
Author: Julian Sax <jsbc@gmx.de>
Date:   Wed Sep 19 11:46:23 2018 +0200

    HID: i2c-hid: override HID descriptors for certain devices
    
    [ Upstream commit 9ee3e06610fdb8a601cde59c92089fb6c1deb4aa ]
    
    A particular touchpad (SIPODEV SP1064) refuses to supply the HID
    descriptors. This patch provides the framework for overriding these
    descriptors based on DMI data. It also includes the descriptors for
    said touchpad, which were extracted by listening to the traffic of the
    windows filter driver, as well as the DMI data for the laptops known
    to use this device.
    
    Relevant Bug: https://bugzilla.redhat.com/show_bug.cgi?id=1526312
```
CC @NeQuissimus
