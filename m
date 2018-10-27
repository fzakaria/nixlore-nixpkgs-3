From: "jcrben" <jcrben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma5 task manager is too slow
Date: Sat, 27 Oct 2018 18:33:49 +0000
Message-ID: <49162.c433644654@nixpkgs.nixlore.dev>
In-Reply-To: <49162@nixpkgs.nixlore.dev>
References: <49162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49162#issuecomment-433644654
X-GitHub-Login: jcrben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't agree with reporting upstream in both places as a general matter. There's just too many, and it confuses where the fix lies. Do you have a machine running another system? If so, can you try it there? If it's not caused by NixOS, I hope you consider closing this.

NixOS does tend to have unique issue affecting core packages sometimes. One way that I check if it's really a NixOS issue is to run different distributions off a USB drive - I use reFInd as a boot loader. For example you can install Arch following http://valleycat.org/linux/arch-usb.html?i=2 - I also installed Ubuntu on a USB drive (altho it was a pain as the installer has bugs; manually installed bootloader roughly following https://gist.github.com/0x414A/7f1c27ac24f05a42ed43aa73946a7033).

I sometimes hang around KDE areas, but when I get the chance I recommend that they pull more of their stuff into plugins and do not explicitly support it in the core (which is not to say that they could extract Task Manager as optional). I recommend that NixOS does the same - if we could modularize KDE to have as few widgets shipping into NixOS by default as possible, we reduce our maintenance burden and your complaint about "full system".
