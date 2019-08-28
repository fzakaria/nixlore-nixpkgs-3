From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking issue for Raspberry Pi 3B+ and the latest kernel
Date: Wed, 28 Aug 2019 16:10:17 +0000
Message-ID: <66960.c525814544@nixpkgs.nixlore.dev>
In-Reply-To: <66960@nixpkgs.nixlore.dev>
References: <66960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/66960#issuecomment-525814544
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be clear, I think the issue I'm tracking is with 19.03 only, unstable / 19.09 should have a recent enough u-boot. The issue comes from the u-boot shipped in 19.03 not knowing about the plus series of boards. (Unverified) It happens to work with the 4.19 kernel, but will not with the more recent (5.1+?) kernels.

Time to HDMI output on stable (19.03) is a known issue that has been fixed on unstable / 19.03. The necessary kernel modules were not present in the initrd. It meant that the system had to be fully mounted and booted until it could mode switch. It could take some time considering it first had to resize the root FS. See #63147 for details.
