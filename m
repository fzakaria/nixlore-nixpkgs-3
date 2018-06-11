From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS AMI executes user data on restart
Date: Mon, 11 Jun 2018 15:40:48 +0000
Message-ID: <41826.c396288565@nixpkgs.nixlore.dev>
In-Reply-To: <41826@nixpkgs.nixlore.dev>
References: <41826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41826#issuecomment-396288565
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Whoops! Not going to have time to look into this for a few days at least, so if you want to take a stab at it, most of the logic for this is in [here](https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/virtualisation/amazon-init.nix#L15-L41).

Easiest solution is probably just to `touch /root/.initialized` and then skip the rebuild if it already exists. We do have a nice VM test for this functionality so it should also be fairly easy to make sure it's doing the right thing.
