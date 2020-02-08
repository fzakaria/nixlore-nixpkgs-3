From: "DieGoldeneEnte" <DieGoldeneEnte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild fails, when xserver.videoDrivers is set to [ "amdgpu-pro" ]
Date: Sat, 08 Feb 2020 20:05:45 +0000
Message-ID: <78031.c583771779@nixpkgs.nixlore.dev>
In-Reply-To: <78031@nixpkgs.nixlore.dev>
References: <78031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/78031#issuecomment-583771779
X-GitHub-Login: DieGoldeneEnte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can't debug this, because I need a newer kernel than amdgpu-pro supports :/ (I will look into that, but that is not a high priority for me at the moment)
At the moment the newest release of amdgpu-pro seems to require something around kernel 4.16 (I could only find the supported Distributions), the build using 5.4 failed for me, but I can't say I fully understand the video-driver setup.

Maybe @corngood could take a look at it? The main problem in this issue is the xorg-version expected by amdgpu-pro (as set in the package) and the xorg version in nixpkgs.

There also is a new version [19.50](https://www.amd.com/en/support/kb/release-notes/rn-rad-lin-19-50-unified).

If someone gets it working on a newer kernel I would gladly help testing.
