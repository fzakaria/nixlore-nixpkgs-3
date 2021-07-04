From: "gadtfly" <gadtfly@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ALSA restore udev rule not working
Date: Sun, 04 Jul 2021 00:05:07 +0000
Message-ID: <54387.c873487577@nixpkgs.nixlore.dev>
In-Reply-To: <54387@nixpkgs.nixlore.dev>
References: <54387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54387#issuecomment-873487577
X-GitHub-Login: gadtfly
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I did some very crude printf-debugging and found that my system *is* executing the first `RUN+="..."` command in `etc/udev/rule.d/90-alsa-restore.rules` sometime during system boot, so my previous comment may be a bit of a red herring.

How about: does something else need to be in place before `alsactl restore` will work?
