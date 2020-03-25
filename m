From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nextcloud: fix upgrade path from 19.09 to 20.03
Date: Wed, 25 Mar 2020 21:09:39 +0000
Message-ID: <82353.rc398171077@nixpkgs.nixlore.dev>
In-Reply-To: <82353.patch.702f645aa8de@nixpkgs.nixlore.dev>
References: <82353@nixpkgs.nixlore.dev> <82353.patch.702f645aa8de@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82353#discussion_r398171077
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -5356,7 +5356,8 @@ in
>  
>    grocy = callPackage ../servers/grocy { };
>  
> -  nextcloud = callPackage ../servers/nextcloud { };

Should we do a `throw` for migration also?
