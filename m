From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termonad: Add wrapper
Date: Tue, 20 Nov 2018 02:51:17 +0000
Message-ID: <50810.rc234854147@nixpkgs.nixlore.dev>
In-Reply-To: <50810@nixpkgs.nixlore.dev>
References: <50810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50810#discussion_r234854147
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/termonad/default.nix b/pkgs/shells/termonad/default.nix
> @@ -0,0 +1,19 @@
> +{ stdenv, ghcWithPackages, makeWrapper, packages }:

It would be great to have a default argument on `packages`.  Something like `(pkgSet: [])`.  That way people wouldn't necessarily have to give a `packages` argument.  

It would also be nice to have a little documentation at the top of this file explaining what the `packages` argument is and some examples of passing stuff to it.

I'd say most(?) Termonad users will want the `colour` and `lens` packages to be available for use in their Termonad config file.
