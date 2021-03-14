From: "fricklerhandwerk" <fricklerhandwerk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: WINE configuration?
Date: Sun, 14 Mar 2021 13:51:28 +0000
Message-ID: <10165.c798911508@nixpkgs.nixlore.dev>
In-Reply-To: <10165@nixpkgs.nixlore.dev>
References: <10165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10165#issuecomment-798911508
X-GitHub-Login: fricklerhandwerk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also think offering infrastructure is a good thing. Not sure about complexity. Looks more like the approach is just opaque, and shedding some light onto it would suffice to get people going.

For a motivational example see [SoftEther](https://www.softether.org/) VPN, which is [available in nixpkgs](https://github.com/NixOS/nixpkgs/blob/f7574a5c8fefd86b50def1827eadb9b8cb266ffd/pkgs/servers/softether/4.29.nix), but only has a Windows GUI (which is refreshingly good, IMHO!) that you can run with `wine` to manage local or remote servers or clients.

For reference, in case somebody gets interested in this again:

Here is a mailing list conversation from 2017: [packaging windows applications through wine](https://releases.nixos.org/nix-dev/2017-April/023545.html) with [an example](https://github.com/openlab-aux/vuizvui/blob/97e440e996e9c418e46af3dbcdba58595b5c11ea/pkgs/aszlig/santander/default.nix#L63-L74) using `xdotool` to click installer buttons.

> Combination of bindfs+unionfs works well.
(bindfs for mangle permissions from 0444 to 0644, otherwise unionfs show
files from store as read-only. I picked unionfs as more bullet-proof,
don't know how kernel' overlayfs behave here)

@avnik do you have some sample code to show how exactly it works?
