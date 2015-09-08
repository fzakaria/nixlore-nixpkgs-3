From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Remove desktopManagerHandlesLidAndPower
Date: Tue, 08 Sep 2015 14:51:47 +0000
Message-ID: <9642.c138590745@nixpkgs.nixlore.dev>
In-Reply-To: <9642@nixpkgs.nixlore.dev>
References: <9642@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9642#issuecomment-138590745
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So we kept the option, but no desktopManager uses it anymore? Not sure if that’s the way to go …

The use cases I can think about:
1. You don’t have a DM; then you probably want to configure it, but: You want to configure _how_ lid and power should be handled, e.g. whether to go to standby on closing the lid, systemwide
2. You have a DM: Then you want the DM to handle it, and default to above system-wide configuration.

It’s the multiuser problem again, there is no good way to cater more than one user on nixos.
