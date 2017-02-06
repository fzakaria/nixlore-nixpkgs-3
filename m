From: "aatxe" <aatxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xmonad: Cannot use xmonad-contrib on NixOS.
Date: Mon, 06 Feb 2017 04:15:36 +0000
Message-ID: <22381.c277583195@nixpkgs.nixlore.dev>
In-Reply-To: <22381@nixpkgs.nixlore.dev>
References: <22381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22381#issuecomment-277583195
X-GitHub-Login: aatxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I seem to have spoken too soon. While it worked once, upon reboot, the changes did not persist (I added avoidStruts because of xmobar) and it once again fails to compile, unable to find the import, when I do Meta-Q. 

After some testing, it seems to *only* work if I do the following:

1. Completely delete everything in .xmonad.
2. Restart with Meta-Shift-Q.
3. With default config, remake .xmonad and move xmonad.hs into it.
4. Restart again with Meta-Shift-Q.

Any other process appears to result in it breaking, including reboots.
