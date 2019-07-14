From: "spacekookie" <spacekookie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] squid, squid4: bump/add patch fixing CVE-2019-13345
Date: Sun, 14 Jul 2019 21:56:06 +0000
Message-ID: <64744.rc303263072@nixpkgs.nixlore.dev>
In-Reply-To: <64744.patch.5b0db58bc167@nixpkgs.nixlore.dev>
References: <64744@nixpkgs.nixlore.dev> <64744.patch.5b0db58bc167@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64744#discussion_r303263072
X-GitHub-Login: spacekookie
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

I think it'd probably be nicer to keep the patch in `nixpkgs` itself, just to minimise network access dependencies
