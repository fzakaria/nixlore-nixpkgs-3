From: "ChrisWills" <ChrisWills@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add modprobe.d config options for stage 1 (initrd)
Date: Sun, 14 Jul 2019 20:31:47 +0000
Message-ID: <64737.c511233121@nixpkgs.nixlore.dev>
In-Reply-To: <64737@nixpkgs.nixlore.dev>
References: <64737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64737#issuecomment-511233121
X-GitHub-Login: ChrisWills
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, looks like there is some history here! 

This pull request and #54891 are similar in that they avoid blindly pulling a bunch of firmware into the initrd. The primary difference between the two is that in mine we completely decouple /etc/modprobe.d/nixos.conf in stage 1 vs stage 2, whereas in #54891 the firmware is just filtered out of /etc/modprobe.d/nixos.conf in stage 2 and placed in stage 1.

There are pros and cons to either approach but I prefer fine grained control even though it comes with a little more complexity. Other distros like Fedora for example have complicated tools to manage initrds (see: dracut) so it feels like complex but fine grained control over the initrd is inevitably going to be required.
