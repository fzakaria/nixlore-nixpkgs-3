From: "rhendric" <rhendric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Installing NixOS in a container with a non-NixOS host is painful
Date: Fri, 23 Mar 2018 05:53:47 +0000
Message-ID: <9884.c375552903@nixpkgs.nixlore.dev>
In-Reply-To: <9884@nixpkgs.nixlore.dev>
References: <9884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9884#issuecomment-375552903
X-GitHub-Login: rhendric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, not quite. It seems that using `Boot=no` does remove the need for `/sbin/init` (it also removes the need for `/etc/os-release`, so #35364 isn't even necessary), but it replaces it with a need for a `/usr` directory (see [nspawn.c](https://github.com/systemd/systemd/blob/97a33b126c845327a3a19d6e66f05684823868fb/src/nspawn/nspawn.c#L3975)), which I had to manually create.

(Sorry for taking so long to get around to this; I tried a few times earlier but my free time always seemed to intersect with Hydra being down.)
