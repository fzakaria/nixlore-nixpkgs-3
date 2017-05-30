From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wip: openstackclient: 1.7.1 -> 3.11.0
Date: Tue, 30 May 2017 08:56:45 +0000
Message-ID: <25898.c304816563@nixpkgs.nixlore.dev>
In-Reply-To: <25898@nixpkgs.nixlore.dev>
References: <25898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25898#issuecomment-304816563
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The main problem is that the request library is used by other openstack dependencies (directs and transitives) and I then need to also override them. I tryied to do this for `keystone` (which have a lot of common deps with openstackclient) but we concluded this is not the good way (https://github.com/NixOS/nixpkgs/issues/25752). This is why I started to use `pypi2nix`.
