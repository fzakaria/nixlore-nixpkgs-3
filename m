From: "mcs0042" <mcs0042@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Completely freezes when shutting down / rebooting / logging out
Date: Wed, 27 Jun 2018 06:44:26 +0000
Message-ID: <40388.c400560925@nixpkgs.nixlore.dev>
In-Reply-To: <40388@nixpkgs.nixlore.dev>
References: <40388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40388#issuecomment-400560925
X-GitHub-Login: mcs0042
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At least for me, it would seem that [this](https://wiki.archlinux.org/index.php/NVIDIA_Optimus#Lockup_issue_.28lspci_hangs.29) issue was causing all the shutdown problems. 

I switched back to Manjaro a couple of weeks after running into this problem only to run into similar troubles before eventually finding the wiki post. As suggested by [this](https://github.com/Bumblebee-Project/Bumblebee/issues/764#issuecomment-234494238) comment, I added `acpi_osi=! acpi_osi="Windows 2009"` to my kernel parameters (I have a Gigabyte Aero 15, so I thought I should probably try the workaround recommended for the Gigabyte P35V5) and the issue seemed to disappear completely. After a few days of using Manjaro without any issues, I decided to give Nix another go, using the kernel parameter workaround this time. Since installing Nix early this afternoon and changing the parameters, I've not run into any shutdown/reboot/logout issues whatsoever.

I thought I should post this now, in case anyone is looking for a fix. I'll report back in a couple of days, just in case the issue turns out to be something else and the shutdown problems reappear.
