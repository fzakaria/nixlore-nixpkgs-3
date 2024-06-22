From: "MoshPitCodes" <MoshPitCodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos graphical install ISO results in black screen on vmware workstation
Date: Sat, 22 Jun 2024 13:05:46 +0000
Message-ID: <16569.c2184026236@nixpkgs.nixlore.dev>
In-Reply-To: <16569@nixpkgs.nixlore.dev>
References: <16569@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16569#issuecomment-2184026236
X-GitHub-Login: MoshPitCodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I just went back to try again, and here is what I did so far:

Disabling 3D Acceleration completely
- This makes the VM boot into the graphical ISO and the installer is started automatically

I have used guided partitioning and enabled SWAP with no hibernation. However, the installation fails with the following error message:

`failed while activating:/dev/mapper//dev/sda3`

Disabling the SWAP option completely seems to resolve the issue and the installer finishes successfully. However, the progress bar was sitting at 46% the entire time, logs showed packages being copied etc., so probably just a visual issue. I can boot into the installed OS and everything seems to work fine at this point.

Is anyone able and willing to explain to me what might be happening here? I can't make sense of any of this. I have also tried with Ubuntu 24.04 with the original settings posted above, works fine with no issues.
