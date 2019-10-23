From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: auto-enable preferred display managers for DE's
Date: Wed, 23 Oct 2019 04:07:47 +0000
Message-ID: <71515.c545256597@nixpkgs.nixlore.dev>
In-Reply-To: <71515@nixpkgs.nixlore.dev>
References: <71515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71515#issuecomment-545256597
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe a solution would be an option like ...xserver.displayManager.activated = "lightdm"; because there can only be a single displayManager enabled anyway?

Right, how about we introduce a `xserver.displayManager.default` pretty much the same as `desktopManager.default`. Not sure I didn't do this initially, it would be a lot simpler.
This would also be a chance to improve another thing, you can actually enable multiple display managers, and it will fail with an error like `displayManager.job.execCmd` being defined multiple times.
Definitely not user friendly.
