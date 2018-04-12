From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxima: add various fixes, re-add ecl support
Date: Thu, 12 Apr 2018 09:42:58 +0000
Message-ID: <38812.rc181023244@nixpkgs.nixlore.dev>
In-Reply-To: <38812.rc180976636@nixpkgs.nixlore.dev>
References: <38812@nixpkgs.nixlore.dev> <38812.rc180976636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38812#discussion_r181023244
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/maxima/default.nix b/pkgs/applications/science/math/maxima/default.nix
> @@ -11,15 +11,17 @@ let
>        (stdenv.lib.filter (x: x != null) [ sbcl ecl rlwrap tk gnuplot ]);
>  in
>  stdenv.mkDerivation ({
> +  inherit version;

Ah, crap, now I see it. Sorry, I wasn't thinking straight there for a second.
