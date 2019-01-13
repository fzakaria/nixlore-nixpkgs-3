From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: geary fails to build on master
Date: Sun, 13 Jan 2019 08:10:18 +0000
Message-ID: <53864.c453810443@nixpkgs.nixlore.dev>
In-Reply-To: <53864@nixpkgs.nixlore.dev>
References: <53864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53864#issuecomment-453810443
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it [first broke](https://hydra.nixos.org/job/nixpkgs/trunk/gnome3.geary.x86_64-linux) the last staging-next merge (not the one today), in particular `vala` was upgraded, so I suspect that's the root cause. The [changes from the first breakage on trunk](https://hydra.nixos.org/api/scmdiff?type=git&rev1=7d864c6bd6391baa516118051ec5fb7e9836280e&rev2=5489e49ebb5cb9b973133fcd70d3196fb12acc0b&uri=https%3A%2F%2Fgithub.com%2FNixOS%2Fnixpkgs.git&branch=).
