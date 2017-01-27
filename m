From: "globin" <globin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pstoedit,plotutils: fix for darwin and mark not broken
Date: Fri, 27 Jan 2017 11:50:44 +0000
Message-ID: <22196.rc98188385@nixpkgs.nixlore.dev>
In-Reply-To: <22196.patch.9ba80f180e3a@nixpkgs.nixlore.dev>
References: <22196@nixpkgs.nixlore.dev> <22196.patch.9ba80f180e3a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22196#discussion_r98188385
X-GitHub-Login: globin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/graphics/plotutils/default.nix b/pkgs/tools/graphics/plotutils/default.nix
> @@ -52,6 +52,5 @@ stdenv.mkDerivation rec {
>  
>      license = stdenv.lib.licenses.gpl2Plus;
>      maintainers = [ stdenv.lib.maintainers.marcweber ];
> -    platforms = stdenv.lib.platforms.gnu;

Don't remove this line, change it to `platforms.unix`
