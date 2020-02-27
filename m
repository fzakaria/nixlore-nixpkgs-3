From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snipe-it: init at 4.8.0 + module
Date: Thu, 27 Feb 2020 00:15:24 +0000
Message-ID: <80037.c591710593@nixpkgs.nixlore.dev>
In-Reply-To: <80037@nixpkgs.nixlore.dev>
References: <80037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80037#issuecomment-591710593
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Is there anyone who feels nix has mature enough infrastructure to ship this application in a robust way? 

I think there's a lot of value in having services like this (and the other PHP applications) in nixpkgs. Services like these often aren't trivial as-is to run on NixOS, so any service that can be packaged like this in nixpkgs is one less service that is stopping someone from moving to NixOS and potentially contributing themselves.

The primary reason why PHP applications are hard to run on NixOS is that they expect to be able to write to the directory containing the application - I don't think #22067 would be able to fix that - only patches and working with upstream can.

> I do not this Nix modules are suitable for this.

I don't think there's anything about web services like this that are inherently unsuitable for being a NixOS module.

> Without #22067, the module is pretty much useless for anything but the most trivial use case. That is also a reason I am not maintaining selfoss module even though I am upstream developer.

I'd push back on this module being "useless for anything but the most trivial use case". The only limitation that this module imposes over a regular install of Snipe-IT on a traditional distribution is that the application source itself is read-only. I expect that the vast majority of users do not patch or modify Snipe-IT and thus are not at a disadvantage from this - and you can still override the package and add more patches. Every configuration option exposed by Snipe-IT in `.env` can be modified through this module and Snipe-IT is fully functional (including the command-line administration tool!) - that's enough to cover the *vast* majority of use-cases.

As far as I can gather, the primary goal of #22067 is to enable modules like this to be written in a web-server agnostic way. While that would be great, and I'd hope that this module could be implemented atop that when/if a solution to #22067 is implemented - I think it's far from true that the module is useless without #22067.
