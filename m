From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd-timesyncd fails at step STATE_DIRECTORY on semi-clean install
Date: Mon, 12 Aug 2019 01:10:34 +0000
Message-ID: <64922.c520277307@nixpkgs.nixlore.dev>
In-Reply-To: <64922@nixpkgs.nixlore.dev>
References: <64922@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/64922#issuecomment-520277307
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andir We're discussing making stateVersion mandatory in above PR, but it would be great if this wouldn't be necessary. In particular the changes you made in https://github.com/NixOS/nixpkgs/pull/61321/commits/024a383d64036dab02157927369ca680427aa61d don't seem like they need `stateVersion` as mentioned by @oxij in https://github.com/NixOS/nixpkgs/pull/65314#issuecomment-520118767. `stateVersion` should only really be used for things that have to be migrated *manually*. In this case I'd think this can be done automatically, which would fix this problem for a lot of people that for some reason have a messed up `stateVersion` (which is not optimal, but that's the current state). Another report of this problem just rolled in on IRC.
