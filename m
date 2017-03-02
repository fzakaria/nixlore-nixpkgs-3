From: "ndowens" <ndowens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pbrt: 2016-05-19 -> 2017-01-12
Date: Thu, 02 Mar 2017 21:45:59 +0000
Message-ID: <23405.rc104037737@nixpkgs.nixlore.dev>
In-Reply-To: <23405.patch.c7b748c91682@nixpkgs.nixlore.dev>
References: <23405@nixpkgs.nixlore.dev> <23405.patch.c7b748c91682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23405#discussion_r104037737
X-GitHub-Login: ndowens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/pbrt/default.nix b/pkgs/applications/graphics/pbrt/default.nix
> @@ -2,12 +2,12 @@
> [...]
>      url = "https://github.com/mmp/pbrt-v3.git";
> -    rev = "638249e5cf4596e129695c8df8525d43f11573ff";
> -    sha256 = "10ykqrg4zcfb4sfsg3z793c6vld6b6g8bzfyk7ya3yvvc9sdlr5g";
> +    rev = "35b6da3429526f2026fe5e5ebaf36d593e113028";
> +    sha256 = "10lvbph13p6ilzqb8sgrvn9gg1zmi8wpy3hhjbqp8dnsa4x0mhj7";
>    };
>  
>    fetchSubmodules = true;

   meta = {
     homepage = "http://pbrt.org";
     description = "The renderer described in the third edition of the book 'Physically Based Rendering: From Theory To Implementation'";
     platforms = stdenv.lib.platforms.linux ;
-    license = stdenv.lib.licenses.bsd3;
+    license = stdenv.lib.licenses.bsd2;
     maintainers = [ stdenv.lib.maintainers.juliendehos ];
     priority = 10;
   };

Could do:
meta = with stdenv.lib; {
  homepage = "http://pbrt.org";
  description = "The renderer described in the third edition of the book 'Physically Based Rendering: From Theory To Implementation'";
  platforms = platforms.linux;
 license = licenses.bsd2;
 maintainers = [ maintainers.juliendehos ];
 priority = 10;
