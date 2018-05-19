From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lua5.1: fix broken source fetch
Date: Sat, 19 May 2018 09:33:19 +0000
Message-ID: <40748.rc189430098@nixpkgs.nixlore.dev>
In-Reply-To: <40748.rc189422097@nixpkgs.nixlore.dev>
References: <40748@nixpkgs.nixlore.dev> <40748.rc189422097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40748#discussion_r189430098
X-GitHub-Login: xeji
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

`anonscm.debian.org` was moved and restructured, see #39927. You can try to find the original patch somewhere in `salsa.debian.org`. Unfortunately the `sources.debian.org` Debian URLs are not under version control, so they're not stable either and should not be used with `fetchpatch`.

Currently the best solution for these Debian patches is to download the correct patch manually and add it to nixpkgs.
