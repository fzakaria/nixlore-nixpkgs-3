From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libc: set the 'zonedir' from tzdata package
Date: Fri, 02 May 2014 10:08:17 +0000
Message-ID: <2447.c42012769@nixpkgs.nixlore.dev>
In-Reply-To: <2447@nixpkgs.nixlore.dev>
References: <2447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2447#issuecomment-42012769
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-1 on this proposal.

Forcing every Nix user in the world to re-build and/or re-download their entire system every time the _timezone database_ changes is really excessive, IMHO. On NixOS, this entire issue doesn't exist in the first place and on non-NixOS systems, @klao should simply installl `tzdata` into his user profile and configure `TZDIR=$HOME/.nix-profile/share/zoneinfo` in `~/.bashrc` or some other appropriate location.
