From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: LUKS single-password unlock
Date: Fri, 11 Aug 2017 14:27:25 +0000
Message-ID: <24386.c321828314@nixpkgs.nixlore.dev>
In-Reply-To: <24386@nixpkgs.nixlore.dev>
References: <24386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24386#issuecomment-321828314
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If I leave crypto_keyfile etc on `/boot` unified to `/`, this means the key (keys?) required to unlock the devices (listed above in my previous comment) needed for `zpool import` will be inside the root zpool. Importing the zpool requires all LUKS devices to be unlocked prior. I don't see how your solution solves the problem?

It's not a good idea to partially import a zpool (which will be degraded because other mirrors will be missing, and you'll need the -f flag) just to get access to the crypto_key, to unlock all subsequent devices and finally reimporting the entire zpool. My zpool consists of 2 drives and 2 ssds, of which the ssds are each split into /boot, zil and l2arc.
