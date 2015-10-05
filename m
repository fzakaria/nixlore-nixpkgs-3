From: "yugawara" <yugawara@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wake-on-lan is not automatically turned on upon boot
Date: Mon, 05 Oct 2015 10:17:21 +0000
Message-ID: <10237@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10237
X-GitHub-Login: yugawara
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I want to be able to shut down my home server (in order to save energy) and wake it up when I want to use it.   This used to be possible with Debian before I switched recently to NixOS using the same hardware.

I have not tested it yet but I don't think it will work.  The reason is the command ethtool enp2s0 shows  Wake-on: d

According to https://wiki.archlinux.org/index.php/Wake-on-LAN , this should show g  

My original question on the mailing list is:
   https://www.mail-archive.com/nix-dev@lists.science.uu.nl/msg16907.html

The proposed solution on the mailing list does not seem to work because that relies on going-to-sleep event.   I shut down my computer and not put it to sleep so this event will not ne triggered.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/10237
