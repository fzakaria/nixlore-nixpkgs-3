From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libgit2: 0.25.1 -> 0.26.0
Date: Fri, 03 Nov 2017 22:47:17 +0000
Message-ID: <31119.rc148908444@nixpkgs.nixlore.dev>
In-Reply-To: <31119.patch.2b9975c2440c@nixpkgs.nixlore.dev>
References: <31119@nixpkgs.nixlore.dev> <31119.patch.2b9975c2440c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31119#discussion_r148908444
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/misc/gitg/src.nix b/pkgs/desktops/gnome-3/misc/gitg/src.nix
> @@ -1,10 +1,12 @@
> [...]
> +  major = "3.26";
> +  minor = "0";
> +  name = "gitg-${major}.${minor}";
>  
>    src = fetchurl {
> -    url = mirror://gnome/sources/gitg/3.24/gitg-3.24.0.tar.xz;
> -    sha256 = "3e4ec4a8ae83bc7ced8c7610927ade70e37daa5e8beeb4f357a6ea30b4cc951e";
> +    url = "mirror://gnome/sources/gitg/${major}/${name}.tar.xz";

The attributes will be erased in the next gnome update. You can update the file the same way using `maintainers/scripts/gnome.sh update gitg 3.26`.
