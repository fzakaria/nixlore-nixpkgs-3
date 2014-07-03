From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing ZFS on the initial boot
Date: Thu, 03 Jul 2014 09:24:30 +0000
Message-ID: <3125.c47884838@nixpkgs.nixlore.dev>
In-Reply-To: <3125@nixpkgs.nixlore.dev>
References: <3125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3125#issuecomment-47884838
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I ran into the same problems related to md0 and md127 as you, but I don't know why it happens.

I may have artificially changed the instructions to use md127 instead of md0 to make them internally consistent. But I guess this should be corrected...

It seems that on my system, after it has been installed, the device always comes up as md127. I'm not sure, but maybe you have to login, manually bring up /boot, continue booting as normal then do a "nixos-rebuild switch" so that NixOS detects md127 and changes the configuration?

This should definitely be filed as a new issue... probably other people can help you with this more than me, as it isn't related to ZFS and I don't have much expertise with mdadm...
