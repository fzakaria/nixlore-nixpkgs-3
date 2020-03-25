From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: fix upgrade path from 19.09 to 20.03
Date: Wed, 25 Mar 2020 21:11:51 +0000
Message-ID: <82353.rc398172269@nixpkgs.nixlore.dev>
In-Reply-To: <82353.rc398171077@nixpkgs.nixlore.dev>
References: <82353@nixpkgs.nixlore.dev> <82353.rc398171077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82353#discussion_r398172269
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5356,7 +5356,8 @@ in
>  
>    grocy = callPackage ../servers/grocy { };
>  
> -  nextcloud = callPackage ../servers/nextcloud { };

In that case, `pkgs ? nextcloud` would be true, right? (for further context about this, I recommend to read https://github.com/NixOS/nixpkgs/pull/82353#issuecomment-598269471 since @fpletz and I already had a fairly long discussion about possible corner-cases :D)
