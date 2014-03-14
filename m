From: "edolstra" <edolstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use upstream systemd unit files?
Date: Fri, 14 Mar 2014 11:15:59 +0000
Message-ID: <1936.c37637331@nixpkgs.nixlore.dev>
In-Reply-To: <1936@nixpkgs.nixlore.dev>
References: <1936@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1936#issuecomment-37637331
X-GitHub-Login: edolstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, exactly. Using an upstream unit was problematic because it didn't allow customisation by the user or the module writer. But that's not a problem anymore now.

We may want to have an option like `systemd.unitPackages` (analogous to `services.udev.packages`) listing packages that provide units, and then use them automatically (so you wouldn't even have to declare a unit with baseUnit).
