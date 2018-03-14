From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: get rid of platforms.allBut
Date: Wed, 14 Mar 2018 14:58:25 +0000
Message-ID: <36985.rc174489135@nixpkgs.nixlore.dev>
In-Reply-To: <36985.patch.f79f80dbf267@nixpkgs.nixlore.dev>
References: <36985@nixpkgs.nixlore.dev> <36985.patch.f79f80dbf267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36985#discussion_r174489135
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/buddy/default.nix b/pkgs/development/libraries/buddy/default.nix
> @@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
>      description = "Binary decision diagram package";
>      license = "as-is";
>  
> -    platforms = with stdenv.lib.platforms; allBut cygwin;
> +    platforms = stdenv.lib.platforms.unix; # Once had cygwin problems

`unix` is actually exactly `allBut cygwin` today, but comment is still good because `cygwin` probably should be considered Unix and Windows.
