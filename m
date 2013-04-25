From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Merging x-updates
Date: Thu, 25 Apr 2013 08:37:06 +0000
Message-ID: <490@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/490
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we should just stabilize x-updates and merge it soon (within a few weeks).

Currently contained biggest changes:
- libpng16 is the default (If the bugfix release comes within the time I think we should update .1 -> .2.)
- libjpeg-turbo is the default, see #299 for details.
- mesa 9, which also seems to fix some problems #447 
- gtk3 gets updated 3.2.x -> 3.8.0, also some other GNOME 3.8 stuff (mainly basic libraries, e.g. new glib, etc.)
- xorg-server branch 1.13, #471 
- many smaller library updates
- font rendering changes substantially: the libraries got updated, but most should be caused by the Infinality patches https://github.com/NixOS/nixpkgs/commit/610796d9f2d844ea2c2fb33ba95a14738c41eb25. IMO the fonts look/read significantly better now. Also the configurability should be much better. It costs us some speed but this shouldn't be serious due to font caching. This change still needs some investigation to check again there are no problems with this (I'll do this before merging, if noone wants to do it).

Other things we may potentially want to include:
- gstreamer-1 #479, probably still needs to be reviewed
- cups seems old to me, and all gtk2/3, qt4 depend on it (I'm probably not the right person to handle this)

I'm running the whole system on current x-updates now, so at least the common parts and nvidia driver get some testing. I don't much know e.g. what are the best choices for GFX drivers for Intel and AMD/ATI...

Any thoughts?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/490
