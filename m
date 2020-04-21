From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 19.09 + lightdm + home-manager cannot log in
Date: Tue, 21 Apr 2020 21:09:40 +0000
Message-ID: <70142.c617415590@nixpkgs.nixlore.dev>
In-Reply-To: <70142@nixpkgs.nixlore.dev>
References: <70142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/70142#issuecomment-617415590
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like exactly this same issue has happened again in 20.03, which resulted in an unpleasant half-hour of vterm configuration debugging when I updated. lightdm requires some sessions defined to let you log in, and there are none defined by default. Enabling any session at all fixes things, because the nixos session wrapper script tries ~/.xsession before doing what it's supposed to.

I see https://github.com/NixOS/nixpkgs/pull/68371 might have been a fix, but it's been abandoned for a few months.
