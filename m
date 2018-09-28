From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud module: init
Date: Fri, 28 Sep 2018 10:20:49 +0000
Message-ID: <47159.rc221207762@nixpkgs.nixlore.dev>
In-Reply-To: <47159.patch.ebd38185c8f5@nixpkgs.nixlore.dev>
References: <47159@nixpkgs.nixlore.dev> <47159.patch.ebd38185c8f5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47159#discussion_r221207762
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/release.nix b/nixos/release.nix
> @@ -360,7 +360,7 @@ in rec {
>    tests.netdata = callTest tests/netdata.nix { };
>    tests.networking.networkd = callSubTests tests/networking.nix { networkd = true; };
>    tests.networking.scripted = callSubTests tests/networking.nix { networkd = false; };
> -  tests.nextcloud = callTest tests/nextcloud.nix { };
> +  tests.nextcloud = callSubTests tests/nextcloud { };

I'm not sure if this is the correct way to do this
