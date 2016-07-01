From: "avnik" <avnik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: urxvtc sometimes stops working
Date: Fri, 01 Jul 2016 10:10:50 +0000
Message-ID: <16115.c229910664@nixpkgs.nixlore.dev>
In-Reply-To: <16115@nixpkgs.nixlore.dev>
References: <16115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16115#issuecomment-229910664
X-GitHub-Login: avnik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Actually is a "normal" urxvtd behaviour, it have some incompatibles between running version of `urxvtd` and current `urxvtc`.  (same problem occurend in debian after urxvt upgrade).

Spawn new urxvtd is a fast and dirty solution.

More precious solution may require patching of urxvtd -- quit daemon if all terminal sessions ends (and enter into this mode by signal). Then it allow using  systemd activation and signal current (old) instance of daemon on upgrades.
