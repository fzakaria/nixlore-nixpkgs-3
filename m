From: "berdario" <berdario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python35Packages.tornado fails to build
Date: Wed, 13 Apr 2016 06:40:06 +0000
Message-ID: <14634.c209255543@nixpkgs.nixlore.dev>
In-Reply-To: <14634@nixpkgs.nixlore.dev>
References: <14634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14634#issuecomment-209255543
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh I'm using `nix-env -i` because `nix-shell` doesn't have the `-f` flag (which I'm using in this case for example to select the nixpkgs clone, which I added to `NIX_PATH` as `<nixtrunk>`)

My nixpkgs was at commit 48972763c86066c, I just `git pull`ed and the problem also happens at 81cedab4f1fe95, as well as a14decf

I presume that maybe the tornado tests aren't properly isolated/reproducible and will fail on a Ubuntu system while running fine on Nixos?
