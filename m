From: "netixx" <netixx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/openvswitch : upgrade 2.5.4 -> 2.9.2 and vlans
Date: Tue, 27 Feb 2018 12:51:10 +0000
Message-ID: <35127.c368863257@nixpkgs.nixlore.dev>
In-Reply-To: <35127@nixpkgs.nixlore.dev>
References: <35127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35127#issuecomment-368863257
X-GitHub-Login: netixx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Including both version seems the most flexible choice to me too !

I am not sure how we should implement (I am not very familiar with package building...), do we include a `lts` flag on the package ? What should the default value be (false ?) ?

Also, should there be a nixos flag as well ?

EDIT:
I propose the following (pushed):
- add `openvswitch-lts` in all-packages.nix, calling `openvswitch/lts.nix`, this way, we don't break LTS build if we change the latest build (`default.nix`) because they are totally independent.
- use the already existing option `config.virtualisation.vswitch.package` to choose the version to use.

If this seems good to you, should I bring back the IPsec options in Nixos (if package == openvswitch-lts) given they did not work in the first place ?
