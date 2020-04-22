From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Digitalocean metadata doesn't work anymore after switching to 20.03
Date: Wed, 22 Apr 2020 17:33:22 +0000
Message-ID: <85796.c617923441@nixpkgs.nixlore.dev>
In-Reply-To: <85796@nixpkgs.nixlore.dev>
References: <85796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85796#issuecomment-617923441
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I fixed this by enabling Link-Local addressing in networkd.

However changing the `.networks` option didn't result in `networkd` applying the change (`networkd` didn't restart) which is a bug

After manually restarting networkd the route was corrected but still couldn't access. After rebooting it did work

Fix is here for people interested: https://github.com/arianvp/nixos-stuff/commit/00253407df668fb436d1d7d8263a660b3d0fb921
