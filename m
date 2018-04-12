From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] maxima: add various fixes, re-add ecl support
Date: Thu, 12 Apr 2018 06:32:53 +0000
Message-ID: <38812.rc180976636@nixpkgs.nixlore.dev>
In-Reply-To: <38812.patch.eb119b045a28@nixpkgs.nixlore.dev>
References: <38812@nixpkgs.nixlore.dev> <38812.patch.eb119b045a28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38812#discussion_r180976636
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

I'm not sure what that `version` attribute is for. Nix doesn't use it, and the derivation doesn't reference it either, so this seems superfluous.
