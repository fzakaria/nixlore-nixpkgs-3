From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Modify buildGoModules to use -mod=vendor instead of the go package cache.
Date: Thu, 14 May 2020 03:59:34 +0000
Message-ID: <86376.rc424857523@nixpkgs.nixlore.dev>
In-Reply-To: <86376.rc424308437@nixpkgs.nixlore.dev>
References: <86376@nixpkgs.nixlore.dev> <86376.rc424308437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86376#discussion_r424857523
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/pistol/default.nix b/pkgs/tools/misc/pistol/default.nix
> @@ -15,8 +15,7 @@ buildGoModule rec {
>      sha256 = "1d9c1bhidh781dis4427wramfrla4avqw9y2bmpjp81cqq3nc27d";
>    };
>  
> -  modSha256 = "0r062nka72ah2nb2gf8dfrrj4sxadkykcqjzkp4c9vwk93mhw41k";
> -  buildFlagsArray = [ "-ldflags=-s -w -X main.Version=${version}" ];

It's one file - why download extra files?
