From: "lucabrunox" <lucabrunox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Composable docker images with Nix
Date: Fri, 27 Nov 2015 01:15:47 +0000
Message-ID: <11156.c160013819@nixpkgs.nixlore.dev>
In-Reply-To: <11156@nixpkgs.nixlore.dev>
References: <11156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11156#issuecomment-160013819
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks.

It will use space in the store once for the base image, then temp space for unpacking, the new layer in the store and the result in the store. The vm for runAsRoot uses by default a 1gb disk. All this is probably still less than what's required by docker. All can be garbage collected after you get the result.

For example you want a debian as base and nix software, because you may want debian tools and environment or some apt packages. Or some base fancy openstack image, wordpress, rails, anything that is not in nixpkgs or hard to package, then layer your app on top of it. Because your sysadm knows debian and provides base debian images... Whatever.
