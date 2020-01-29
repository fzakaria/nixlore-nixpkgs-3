From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS option boot.extraModprobeConfig not avaible in initrd
Date: Wed, 29 Jan 2020 15:44:27 +0000
Message-ID: <25456.c579819317@nixpkgs.nixlore.dev>
In-Reply-To: <25456@nixpkgs.nixlore.dev>
References: <25456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25456#issuecomment-579819317
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just ran into this for another module and had to move some options to `kernelParams` as a result. It would be nice if a proper solution could be found...

So it looks like there's a story behind this way back from 2014: It was fixed in #3505 and then quickly reverted again: 4a4c051a95b6b8da3a13d7955087e915e6dd4bf7. The problem appears to be that `options firmware_class path=/nix/store/...-firmware/lib/firmware` can be set in modprobe.conf, which I guess blows up the initrd closure/image?
