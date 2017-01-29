From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] bashdb: init at 4.4-0.92
Date: Sun, 29 Jan 2017 20:48:00 +0000
Message-ID: <22275.rc98362780@nixpkgs.nixlore.dev>
In-Reply-To: <22275.rc98361759@nixpkgs.nixlore.dev>
References: <22275@nixpkgs.nixlore.dev> <22275.rc98361759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22275#discussion_r98362780
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/bashdb/default.nix b/pkgs/development/tools/misc/bashdb/default.nix
> @@ -1,10 +1,15 @@
>  { stdenv, fetchurl }:
>  
> +let
> +  basename = "bashdb-4.4-0.92";

For very complicated stuff it may be clearer to use explicit recursion (to not lose track of what is being referred to exactly), but it's almost always better to use `rec` if possible.
