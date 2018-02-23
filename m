From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cups service: fix printing for chrome
Date: Fri, 23 Feb 2018 10:13:57 +0000
Message-ID: <35190.c367967586@nixpkgs.nixlore.dev>
In-Reply-To: <35190@nixpkgs.nixlore.dev>
References: <35190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35190#issuecomment-367967586
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@abbradar 

> That's strange; at least on Ubuntu socket is placed there too

Right.

> Not sure about "who creates it" part

I mean `/var/run/cups` folder. I've once got a situation where CUPS wouldn't create `/var/run/cups/cups.sock` socket because `/var/run/cups` folder was not exist.

> Either way, why would our Chromium use /var/run/cups.sock instead?

Not only Chromium. I've straced Firefox, and by some reason it only looks for `/var/run/cups.sock` too: https://github.com/NixOS/nixpkgs/issues/34963 Maybe something is broken only on my system?
