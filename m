From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Don't conflate dependencies in `setup.sh`
Date: Wed, 26 Aug 2015 20:09:28 +0000
Message-ID: <4855.c135156661@nixpkgs.nixlore.dev>
In-Reply-To: <4855@nixpkgs.nixlore.dev>
References: <4855@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4855#issuecomment-135156661
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lethalman :+1: I think this makes sense, but you probably want to consider the lack of the file as a proof of a native packages versus a cross-compiled package,

Thus having `nix-support/host-system` which contains name of the system on which these binaries/libraries can be executed safely, might makes more sense.  Note, that having the name of the host-system is better if we want to import these packages in the nix store of another computer.

Thus the rule would be that if the file does not exists, we assume that this is the same system, and if it does, then we check against the system on which we are building.
