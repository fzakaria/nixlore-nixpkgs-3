From: "0xABAB" <0xABAB@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nixos: robustness of device mounts
Date: Sat, 29 Apr 2017 19:48:06 +0000
Message-ID: <1858.c298190537@nixpkgs.nixlore.dev>
In-Reply-To: <1858@nixpkgs.nixlore.dev>
References: <1858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1858#issuecomment-298190537
X-GitHub-Login: 0xABAB
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Anyway, this is why you should always use /dev/disk/by-uuid or /dev/disk-by-label.

@edolstra I agree that this is what should be done. I don't see why we should even support any other configuration and to properly model this in NixOS, we should treat it as an error to configure it in any other way. 

It's just a matter of protecting the user against themselves. /dev/sda1, etc. are meant for kernel developers, not system developers. If one is a kernel developer, we could add a flag `kerneldeveloper', which then disables all such protections (which I am sure some people would be against to have). This way, for the majority of the people it will just work.
