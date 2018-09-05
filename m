From: "DIzFer" <DIzFer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: make NixOS more SSD-friendly
Date: Wed, 05 Sep 2018 20:52:46 +0000
Message-ID: <46109.c418877537@nixpkgs.nixlore.dev>
In-Reply-To: <46109@nixpkgs.nixlore.dev>
References: <46109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46109#issuecomment-418877537
X-GitHub-Login: DIzFer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAIK, solving this is as simple as configuring the mountpoint for /nix/store, via `fileSystems."/nix/store".*`. By its very nature, NixOS doesn't have this kind of defaults, since it's a particular configuration step that depends on user preference and hardware layout. Therefore, there's nothing really to do on the coding side.

However, I think that would be missing the point of having an SSD, since then all your software would be on a slow device. I'd suggest looking into bcache{,fs}, so that it's your kernel the one to decide where to put each bit.
