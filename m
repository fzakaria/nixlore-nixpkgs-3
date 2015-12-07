From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemctl --user stopped working
Date: Mon, 07 Dec 2015 18:27:19 +0000
Message-ID: <11480.c162615147@nixpkgs.nixlore.dev>
In-Reply-To: <11480@nixpkgs.nixlore.dev>
References: <11480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/11480#issuecomment-162615147
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The change causes significant re-builds, but it's not a stdenv change AFAIC. Without this patch, a lot of people's installations are badly broken, and IMHO the benefit of fixing that outweighs the costs of the re-builds.

Merging the changes into the `NixOS/systemd` repository would be nice, of course, but there's no technical reason why it needs to be done before we can do the update. (Unless I'm missing anything?) We can update the NixOS variant of that repo later and switch back to it -- and we should! -- but ultimately the question of whether the codes lives in place _A_ or _B_ feels like a technicality that doesn't matter so much.
