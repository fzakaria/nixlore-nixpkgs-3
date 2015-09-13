From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Segmentation fault: bzflag and Red Eclipse fail to run on non-NixOS, likely Mesa version mismatch
Date: Sun, 13 Sep 2015 23:00:59 +0000
Message-ID: <9840.c139927184@nixpkgs.nixlore.dev>
In-Reply-To: <9840@nixpkgs.nixlore.dev>
References: <9840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9840#issuecomment-139927184
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this way is probably a dead-end. The easiest way forward would probably be to use the Catalyst libGL in Nixpkgs. There's an option to build just the libraries, so you should be able to use it with your host kernel module. The kernel driver interface should be very stable (e.g. I know it's stable between 32- and 64-bit kernels), but if it doesn't work out-of-the-box, you would only have to modify the package to use the same version of Catalyst as is on your system.
