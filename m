From: "cumber" <cumber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dell XPS 13 9333 touchpad doesn't work on kernel 3.18
Date: Sun, 25 Oct 2015 23:41:31 +0000
Message-ID: <9133.c150988149@nixpkgs.nixlore.dev>
In-Reply-To: <9133@nixpkgs.nixlore.dev>
References: <9133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9133#issuecomment-150988149
X-GitHub-Login: cumber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to get the touchpad working with a kernel newer than 3.14 in the end. I applied a BIOS patch from Dell (I had version A05 installed before, updated to A08). After that it worked with kernel 4.2, but still would not work with 3.18 (and still worked with 3.14). "Not works" here means it doesn't even show up in xinput (or the /dev tree, or device lists I found somewhere under /proc); all cases were the same.

All I was changing between the reboots was choosing one of the following in configuration.nix (or leaving it off entirely to get the default 3.18):

```
linuxPackages = linuxPackages_3_14
linuxPackages = linuxPackages_4_2
```
