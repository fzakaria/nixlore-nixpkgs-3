From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fped: init at unstable-2017-05-11
Date: Sat, 13 Apr 2019 03:53:53 +0000
Message-ID: <51285.c482773540@nixpkgs.nixlore.dev>
In-Reply-To: <51285@nixpkgs.nixlore.dev>
References: <51285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51285#issuecomment-482773540
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, good to know I wasn't crazy.

On Sat, 13 Apr 2019, 06:30 worldofpeace, <notifications@github.com> wrote:

> *@worldofpeace* commented on this pull request.
> ------------------------------
>
> In pkgs/applications/science/electronics/fped/default.nix
> <https://github.com/NixOS/nixpkgs/pull/51285#discussion_r275082186>:
>
> > +, pkgconfig
> +}:
> +
> +with lib;
> +stdenv.mkDerivation rec {
> +  name = "fped-${version}";
> +  version = "unstable-2017-05-11";
> +
> +  src = fetchgit {
> +    url = "git://projects.qi-hardware.com/fped.git";
> +    rev = "fa98e58157b6f68396d302c32421e882ac87f45b";
> +    sha256 = "0xv364a00zwxhd9kg1z9sch5y0cxnrhk546asspyb9bh58sdzfy7";
> +  };
> +
> +  LEX="flex";
> +  RGBDEF="${netpbm}/share/netpbm/misc/rgb.txt";
>
> @expipiplus1 <https://github.com/expipiplus1> This is needed #51285
> (comment)
> <https://github.com/NixOS/nixpkgs/pull/51285#issuecomment-482683277>.
> Things still built because it was on a different linux distro and without
> sandboxing.
>
> Corrected in d571ec0
> <https://github.com/NixOS/nixpkgs/commit/d571ec0df025dfcc17196065e08c157b3b284ee9>
>
> —
> You are receiving this because you were mentioned.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/51285#discussion_r275082186>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AAGRJXEYHAUHS74ONJGNA5DPQEEP3ANCNFSM4GHPR2QA>
> .
>
