From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] msmtp: compiles with keyring support by default
Date: Sat, 21 Oct 2017 11:43:15 +0000
Message-ID: <30584.c338385759@nixpkgs.nixlore.dev>
In-Reply-To: <30584@nixpkgs.nixlore.dev>
References: <30584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30584#issuecomment-338385759
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also used passwordeval but it is a more brittle setup IMO, you need an extra setup. For instance in my case I override msmtp to have access to the python keyring utilities (it's not counted in the msmtp closure size but maybe it should).
As for the closure sizes, I ran sthg like  `du -h -c $(nix-store -qR /nix/store/cm0vwg6l0mhbimz01jr2d2c5ng68xn1i-msmtp-1.6.6/bin/msmtp)` and apparently it goes from  111 to 125M. I am abit surprised by the difference in size. I wonder if I might have done sthg wrong, the 111M closure was in home-manager while the other was via nix-env.
