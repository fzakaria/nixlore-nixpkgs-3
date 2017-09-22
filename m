From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: X Windows freezes on launch since upgrading to 17.03
Date: Fri, 22 Sep 2017 18:01:38 +0000
Message-ID: <29290.c331519127@nixpkgs.nixlore.dev>
In-Reply-To: <29290@nixpkgs.nixlore.dev>
References: <29290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29290#issuecomment-331519127
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Wait, what do you mean commenting out everything but xterm?

And yes from my understanding, it should "load a prompt", i.e. an xterm window, and from memory it's not fullscreen. So if it does get to opening an xterm window, then I believe it means at least it's gone past the display manager.... :thinking:

After it supposedly freezes, can you still access the virtual TTYs by pressing ctrl+alt+F1? Because if you can, then it probably means the keyboard is working okay and it would be something to do with just X then. Also the other thing that could be happening if ctrl+alt+F1 works is that when you try to type in the xterm shell prompt, it simply doesn't display anything because the window may not have focus, but you cannot focus it because you cannot move the mouse, so that might make it seem like the keyboard also doesn't work even though it might.

I also thought this line (from your first dump in the original post of this thread) https://gist.github.com/Sophia-Gold/31d56817b0300cebbc2fbcd6de4e64fa#file-journalctl-gdm-gnome3-xmonad-L1414 could be of interest? And also the last line there as well?

Also the other thing you could try is to get a live usb/disk of a graphical distribution (of any distro) and live boot into it and see if your hardware (mouse and keyboard) work, cause it may even just be that linux doesn't support it yet.. :disappointed: And of course remember to check for the kernel version if your hardware does work (i.e. `uname -a`) on it, so that you can set that in NixOS. Alternatively you could also just try using a newer kernel and see if anything changes: https://nixos.org/nixos/manual/index.html#sec-kernel-config. For example to get the latest kernel, `boot.kernelPackages = pkgs.linuxPackages_latest`.

I'm sort of clueless as to what it could be though. :confused:
