From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gitk does not run
Date: Sat, 25 Apr 2020 18:20:28 +0000
Message-ID: <86003.c619420738@nixpkgs.nixlore.dev>
In-Reply-To: <86003@nixpkgs.nixlore.dev>
References: <86003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/86003#issuecomment-619420738
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the quick reply. I can reproduce this now; the problem has apparently affected other people with other Tcl/Tk software as well, see for instance https://github.com/unknown-horizons/unknown-horizons/issues/2298.

To reproduce, issue `echo "*font: xft:Bitstream Vera Sans Mono" | xrdb -merge`. gitk will fail to start then, even on latest unstable. The problem are the spaces in the font name.

@anm, you can dump your X Resources with `xrdb -query` and remove them for the current session by `xrdb -remove`. This should allow you to use gitk, but is of course not a proper solution. If you can confirm that this indeed solves the issue for you, then the next step is probably to open an upstream bug for gitk.
