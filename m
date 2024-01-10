From: "rardiol" <rardiol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cups pppd file contains invalid path to samsung printer driver after garbage collection
Date: Wed, 10 Jan 2024 05:43:38 +0000
Message-ID: <48701.c1884227840@nixpkgs.nixlore.dev>
In-Reply-To: <48701@nixpkgs.nixlore.dev>
References: <48701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48701#issuecomment-1884227840
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think I ran into this problem but finding this issue I realized splix works too so thanks.

CUPS was looking for an inexistent /nix/store/i8mnndh4qxc97yy9ykkl6jpz6lvrplqx-samsung-UnifiedLinuxDriver-4.01.17/lib/cups/filter/pstospl

 Problem seems to be /etc/cups/ppd/ML-2160-Series.ppd containing a line `*cupsFilter:  "application/vnd.cups-postscript 0 /nix/store/i8mnndh4qxc97yy9ykkl6jpz6lvrplqx-samsung-UnifiedLinuxDriver-4.01.17/lib/cups/filter/pstospl"`. I tried editing the file to troubleshoot and restated CUPS again and printing succeeded and the file was overwritten with the correct cupsFilter value.

Rebooting without touching this file had not fixed the problem. Is there some logic in nix CUPS that knows when to rebuild that file?
