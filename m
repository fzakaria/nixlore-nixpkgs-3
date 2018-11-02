From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simgrid: 3.20 -> 3.21
Date: Fri, 02 Nov 2018 13:25:20 +0000
Message-ID: <49547.rc230371873@nixpkgs.nixlore.dev>
In-Reply-To: <49547.rc230292342@nixpkgs.nixlore.dev>
References: <49547@nixpkgs.nixlore.dev> <49547.rc230292342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49547#discussion_r230371873
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/simgrid/default.nix b/pkgs/applications/science/misc/simgrid/default.nix
> @@ -107,6 +107,6 @@ stdenv.mkDerivation rec {
>      homepage = http://simgrid.gforge.inria.fr/;
>      license = licenses.lgpl2Plus;
>      maintainers = with maintainers; [ mickours ];
> -    platforms = platforms.x86_64;
> +    platforms = stdenv.lib.intersectLists stdenv.lib.platforms.linux stdenv.lib.platforms.x86_64;

thx @7c6f434c, I was looking for that initially but was unable to find the correct name :stuck_out_tongue_winking_eye:
