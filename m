From: "lightbulbjim" <lightbulbjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libblockdev: add gptfdisk as a dependency
Date: Fri, 07 Jun 2019 23:35:05 +0000
Message-ID: <62757.c500070233@nixpkgs.nixlore.dev>
In-Reply-To: <62757@nixpkgs.nixlore.dev>
References: <62757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62757#issuecomment-500070233
X-GitHub-Login: lightbulbjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should fix things as proposed for gnome-disk-utility, note there's more utilities that are expected like this

I forgot to mention that gnome-disk-utility only seems to care about `sgdisk` (at least from this library). Creating various volume types, including btrfs and swap, all work after the change. gnome-disk-utility doesn't support creating LVM or RAID volumes.

There doesn't seem to be anything else in nixpkgs which would rely on further patching either. These are the reverse dependencies according to `nix-review`:

* atom       
* atom-beta  
* cantata     
* clementine
* clementineUnfree
* far2l
* gnome3.gnome-control-center  
* gnome3.gnome-disk-utility
* gnome3.gvfs  
* gvfs
* hal-flash    
* psensor
* rabbitvcs  
* rapid-photo-downloader
* spaceFM
* udiskie  
* udisks
* usermount    
* xfce.gigolo
* xfce.gvfs

As far as I can tell none of them involve creating/formatting filesystems. So I think we're probably safe just to patch the `sgdisk` path, although I'm happy to include the other utilities in the patch for completeness if you'd prefer.

I'd also like it if this could be covered by tests, but without being able to predict new features I'm not sure how to do that effectively.
