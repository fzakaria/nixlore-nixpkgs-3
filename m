From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squid, squid4: bump/add patch fixing CVE-2019-13345
Date: Sun, 14 Jul 2019 22:45:00 +0000
Message-ID: <64744.rc303264725@nixpkgs.nixlore.dev>
In-Reply-To: <64744.rc303263072@nixpkgs.nixlore.dev>
References: <64744@nixpkgs.nixlore.dev> <64744.rc303263072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64744#discussion_r303264725
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/squid/default.nix b/pkgs/servers/squid/default.nix
> @@ -9,6 +9,14 @@ stdenv.mkDerivation rec {
>      sha256 = "1n4f55g56b11qz4fazrnvgzx5wp6b6637c4qkbd1lrjwwqibchgx";
>    };
>  
> +  patches = [
> +    (fetchpatch {

Yeah I'm kind of on the fence with this one - but the general policy these days seems to be only add the patch to nixpkgs if it's unavoidable. This is made less painful because once packages make it into nixpkgs the nix cache grabs a copy of all their http fetches. I can't remember the last time my machine had to fetch a patch from a third party url except when I'm reviewing unmerged work.
