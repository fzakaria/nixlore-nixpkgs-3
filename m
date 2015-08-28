From: "fudanchii" <fudanchii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mutableUsers = false; can lock you out of root
Date: Fri, 28 Aug 2015 14:21:12 +0000
Message-ID: <7308.c135786767@nixpkgs.nixlore.dev>
In-Reply-To: <7308@nixpkgs.nixlore.dev>
References: <7308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7308#issuecomment-135786767
X-GitHub-Login: fudanchii
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@puffnfresh Awesome, that works thanks, just adding a note that it also reverting the system back to 4.12.868 though (obviously).

@domenkozar thanks, sorry for the noise before. Just to keep the ball rolling, this got me thinking, it would probably good for nixos-rebuild if it can detect locking for all users like this and just abort the build. For the very least this will make user aware about what `mutableUsers` really means.

Another alternative is probably to have some options to automatically convert /etc/shadow into passwordFile and let user supply them to configuration.nix.

anyway, thanks.
