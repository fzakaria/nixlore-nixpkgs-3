From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua5.1: fix broken source fetch
Date: Sat, 19 May 2018 02:10:56 +0000
Message-ID: <40748.rc189422097@nixpkgs.nixlore.dev>
In-Reply-To: <40748.patch.9ef2bb204c3e@nixpkgs.nixlore.dev>
References: <40748@nixpkgs.nixlore.dev> <40748.patch.9ef2bb204c3e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40748#discussion_r189422097
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/interpreters/lua-5/5.1.nix b/pkgs/development/interpreters/lua-5/5.1.nix
> @@ -22,8 +22,8 @@ stdenv.mkDerivation rec {
>    patches = (if stdenv.isDarwin then [ ./5.1.darwin.patch ] else [ dsoPatch ])
>      ++ [(fetchpatch {
>        name = "CVE-2014-5461.patch";
> -      url = "http://anonscm.debian.org/cgit/pkg-lua/lua5.1.git/plain/debian/patches/"
> -        + "0004-Fix-stack-overflow-in-vararg-functions.patch?id=b75a2014db2ad65683521f7bb295bfa37b48b389";
> +      url = "https://sources.debian.org/data/main/l/lua5.1/5.1.5-8.1/debian/patches/"
> +        + "0004-Fix-stack-overflow-in-vararg-functions.patch";
>        sha256 = "05i5vh53d9i6dy11ibg9i9qpwz5hdm0s8bkx1d9cfcvy80cm4c7f";

This seems to build fine, but `nix-prefetch-url https://sources.debian.org/data/main/l/lua5.1/5.1.5-8.1/debian/patches/0004-Fix-stack-overflow-in-vararg-functions.patch` returns a different sha256.  Since the old URL doesn't exist anymore I'm not sure if I'm doing something wrong with my command or if this is a different patch, with the same filename, though the pkg seems to build.  Any hints?
