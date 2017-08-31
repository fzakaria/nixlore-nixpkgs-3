From: "rushmorem" <rushmorem@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coredns: 005 -> 010
Date: Thu, 31 Aug 2017 20:45:09 +0000
Message-ID: <28709.rc136444381@nixpkgs.nixlore.dev>
In-Reply-To: <28709.rc136437451@nixpkgs.nixlore.dev>
References: <28709@nixpkgs.nixlore.dev> <28709.rc136437451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28709#discussion_r136444381
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/coredns/default.nix b/pkgs/servers/dns/coredns/default.nix
> @@ -2,20 +2,18 @@
> [...]
> +    owner = "coredns";
>      repo = "coredns";
>      rev = "v${version}";
> -    sha256 = "11wvy3xp9in5ny6h7hp24dq6asc013vrwc6bqiky83dlzasjwkf6";
> +    sha256 = "1f8jclm01w6sc4f7y1lk5gg9bgkvlfdlwh1p8z0sj0v619s68xcj";
>    };
>  
> -  goDeps = ./deps.nix;

> the build fails...
> you probably want to take a look at go2nix.

Yeah, I know. It's still WIP. When I decided to update this package, I noticed that it's now vendoring it's dependencies so I deleted `deps.nix` and removed `goDeps` only to discover that [it's ignoring](https://github.com/coredns/coredns/blob/5eccfa2d1e4b76ac0320dc4123413cb0300a39b9/Gopkg.toml#L1) some dependencies when I tried to build. I don't have time to take care of this at the moment so I will let this sit for now.
