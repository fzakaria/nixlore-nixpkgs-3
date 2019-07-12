From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minecraft-server: 1.14 -> 1.14.3
Date: Fri, 12 Jul 2019 05:40:59 +0000
Message-ID: <63848.rc302834467@nixpkgs.nixlore.dev>
In-Reply-To: <63848.rc302255930@nixpkgs.nixlore.dev>
References: <63848@nixpkgs.nixlore.dev> <63848.rc302255930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63848#discussion_r302834467
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -21661,12 +21661,9 @@ in
> [...]
>  
> -  minecraft-server = minecraft-server_1_14;
> +  minecraft-server = minecraft-server-versions.latest;
>  
> -  inherit (callPackages ../games/minecraft-server { })
> -    minecraft-server_1_14
> -    minecraft-server_1_13_2
> -    minecraft-server_1_12_2;

I would mind:

- It's cruft
- We have precedent for removing old minecraft server versions without notice: c7b36b71efbe541ed8517536de2ffec3db3d9277
- This pull request is to master, which goes to unstable, and isn't expected to maintain backwards compatibility.
