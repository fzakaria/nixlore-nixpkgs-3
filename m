From: "chasevasic" <chasevasic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unit ordering cycle
Date: Sun, 02 Dec 2018 17:32:51 +0000
Message-ID: <47474.c443525203@nixpkgs.nixlore.dev>
In-Reply-To: <47474@nixpkgs.nixlore.dev>
References: <47474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47474#issuecomment-443525203
X-GitHub-Login: chasevasic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main problem for me is that the "tmp.mount" unit gets started after X starts. Then I eventually run into applications crashing or not starting because the X11 sockets in /tmp are missing. This ties back to an age old issue with Linux which is that unix sockets have no standard location. Rather than moving sockets out of tmp, I think it's much better to get tmp mounted as early as possible. 

The reason tmp is not mounting early as it is supposed to, is that someone has decided to make tmp.mount depend on swap.target, which in turn depends on dev-zram.swap . I suspect that the reasoning for this, is either that tmpfs can only access swaps which are already active (I'm not sure if this is the case), or on systems without very much ram zram allows tmpfs to be bigger since it will be compressed.

On my system, there is no need for /tmp to require zram. It would be nice, since /tmp tends to contain text files which benefit from compression. But it is not necessary. 

The solution I would like to accomplish is simply removing the zram dependency from tmp.mount . Currently I am not sure what the best way to do this is. For it to be a proper solution, I think there should also be a switch which toggles whether tmp.mount requires zram, since some people might need that to be the case.

In the meantime, the workaround which has fixed problems I'm having is to move everything from the root filesystem tmp to the new tmpfs tmp after it's been mounted. For me this means mounting my root device in a directory like /mnt then moving /mnt/tmp/* to /tmp/ after /tmp is mounted.

It might be worth looking at the solutions other distros have. I used zram and tmpfs /tmp on both Arch and Gentoo without any problems like this. I believe that I had a simpler zram configuration which just involved loading the kernel module and putting a line in fstab.
