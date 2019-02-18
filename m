From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] toybox: init at 0.8.0
Date: Mon, 18 Feb 2019 01:28:08 +0000
Message-ID: <55367.rc257536560@nixpkgs.nixlore.dev>
In-Reply-To: <55367.patch.88e69dbc5206@nixpkgs.nixlore.dev>
References: <55367@nixpkgs.nixlore.dev> <55367.patch.88e69dbc5206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55367#discussion_r257536560
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/toybox/default.nix b/pkgs/tools/misc/toybox/default.nix
> @@ -0,0 +1,67 @@
> [...]
> +
> +  # tests currently (as of 0.8.0) get stuck in an infinite loop
> +  #doCheck = true;
> +  checkTarget = "tests";
> +
> +  meta = with stdenv.lib; {
> +    description = "Lightweight implementation of some Unix command line utilities";
> +    homepage = "http://landley.net/toybox/";

The site also has HTTPS, which should of course be preferred
