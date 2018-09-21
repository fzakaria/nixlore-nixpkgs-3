From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Can't start display-manager.service on LiveCD
Date: Fri, 21 Sep 2018 19:02:21 +0000
Message-ID: <10381.c423640098@nixpkgs.nixlore.dev>
In-Reply-To: <10381@nixpkgs.nixlore.dev>
References: <10381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10381#issuecomment-423640098
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@corazza I just a similar experience (re)installing NixOS on my mid-late 2014 MacBookPro (MacBookPro11,3) with NVidia graphics. In my case, the problem was that the integrated GPU won't work on MacBooks with dedicated GPUs, but then the open source `nouveau` driver wasn't loaded. I confirmed this by running `lsmod | grep nouveau`, which didn't give any results -- and I know that we don't bundle the proprietary driver, so that could only mean that there was no suitable driver loaded.

IIRC, the `nouveau` driver requires that `nomodeset` _not_ be present on the command line (from testing earlier, this seems correct), so I made sure to select a suitable grub boot entry at startup, then I ran `modprobe nouveau` at the initial shell, then `systemctl start display-manager` worked as expected. During installation, I can then configure the proprietary Nvidia driver in `configuration.nix`.

I'm not really sure where the problem lies: shouldn't the kernel automatically load `nouveau` (unless explicitly blacklisted, as one would do to use the proprietary driver)? It would appear that something somewhere has regressed, because when I installed NixOS on this laptop back in 2015 there was no need to manually load `nouveau`.

Any way, hopefully that helps. I suspect people with AMD GPUs might run into the same sort of issue, in which case they may want to try running the analogous `modprobe radeon`.
