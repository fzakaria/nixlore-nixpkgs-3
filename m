From: "elaOnMars" <elaOnMars@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Radeon graphics ring stalled issue
Date: Tue, 08 May 2018 08:24:00 +0000
Message-ID: <39573.c387324862@nixpkgs.nixlore.dev>
In-Reply-To: <39573@nixpkgs.nixlore.dev>
References: <39573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39573#issuecomment-387324862
X-GitHub-Login: elaOnMars
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The problem has occurred after resuming.
Between the stalled errors were the following messages:
```
drm: r600_ring_test [radeon]
drm: r600_resume [radeon]
```
On the Archlinux Wiki I have read, that "with the radeon driver, power saving is disabled by default and has to be enabled manually if desired. " [https://wiki.archlinux.org/index.php/ATI]

<del>With this in mind installing the "amdgpu" driver would probably not resolve the issue. As I understand the Archlinux Wiki, radeon.dpm=1 must be added to the kernel parameters too.</del>

[[Update: Adding radeon.dpm=1 to the kernelParams
in hardware-configuration.nix has produced a black screen.  --> not the solution]]

I'm unsure how to add those parameters to the nix configuration and hardware files.

To check the power saving settings of the card, use:
```
$ cat  /sys/class/drm/card0/device/power_profile
default
```
As documented here [https://www.x.org/wiki/RadeonFeature/#index3h2
], "\"default\" uses the default clocks and does not change the power state. This is the default behavior."

I'm not sure how to change the content of /sys/class/drm/card0/device/power_profile by default with the nix files.
