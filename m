From: "clacke" <clacke@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unit ordering cycle
Date: Mon, 03 Dec 2018 10:27:58 +0000
Message-ID: <47474.c443661401@nixpkgs.nixlore.dev>
In-Reply-To: <47474@nixpkgs.nixlore.dev>
References: <47474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47474#issuecomment-443661401
X-GitHub-Login: clacke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I suspect that the reasoning for this, is either that tmpfs can only access swaps which are already active (I'm not sure if this is the case)

Sounds very odd and unlikely to me.

> or on systems without very much ram zram allows tmpfs to be bigger since it will be compressed.

It's unlikely that it would require the extra size during boot.

Would be great if someone could explain the reason for the dependency.

[tmp.nix](https://github.com/NixOS/nixpkgs/commit/63d259df32ab969c46aa839a77e8d86cb8f734cf#diff-fd47ccbf7920508a928846b759d1bb64) was added back in 2014 and has never been modified, and it seems to be just activating a service that comes with systemd, so it's unlikely that someone here has actually made the decision to make `tmp.mount` depend on `swap.target`, that reasoning needs to be found in the systemd history.
