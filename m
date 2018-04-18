From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Blank screen after choosing NixOS on LiveCD
Date: Wed, 18 Apr 2018 15:40:06 +0000
Message-ID: <5829.c382431832@nixpkgs.nixlore.dev>
In-Reply-To: <5829@nixpkgs.nixlore.dev>
References: <5829@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5829#issuecomment-382431832
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When I boot NixOS 17.09 or 18.03 live images in UEFI mode in VMWare Workstation 14 under Windows 10 the screen turns black while booting. Maybe other environments are affected too, I don't know, that's just the setup I have to work with. BIOS mode or other distros in UEFI mode work fine tough.  
The last log message I can see is `running udev...`, but the system seems to boot correctly nevertheless, e.g. when I wait a few seconds, blindly type `poweroff` and hit enter the vm shuts down.  
The recommendation to add `nomodeset`  to the kernel parameters fixed it.
