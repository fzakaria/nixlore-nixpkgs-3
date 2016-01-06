From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] crashplan:Bump version, make it all work, and for good measure adopt the package.
Date: Wed, 06 Jan 2016 11:39:13 +0000
Message-ID: <11909.c169304638@nixpkgs.nixlore.dev>
In-Reply-To: <11909@nixpkgs.nixlore.dev>
References: <11909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11909#issuecomment-169304638
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I realised a problem with my approach: If /var/lib/crashplan is a mountpoint, and noauto is set for the mountpoint, then Crashplan will still start even if it fails to mount. Not ideal, but it requires a lot of manual configuration to get there.

That's not a plausible configuration at present, so I'll handle it in a second PR. (Well, I'm possibly the only person on the planet to run that config. ^^)
