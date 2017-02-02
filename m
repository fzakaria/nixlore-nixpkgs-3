From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-tweak-tool: trick autoconf into using python2
Date: Thu, 02 Feb 2017 21:23:49 +0000
Message-ID: <22370.rc99223187@nixpkgs.nixlore.dev>
In-Reply-To: <22370.patch.e2b74824d75c@nixpkgs.nixlore.dev>
References: <22370@nixpkgs.nixlore.dev> <22370.patch.e2b74824d75c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22370#discussion_r99223187
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/3.22/misc/gnome-tweak-tool/default.nix b/pkgs/desktops/gnome-3/3.22/misc/gnome-tweak-tool/default.nix
> @@ -14,6 +14,10 @@ in stdenv.mkDerivation rec {
>  
>    makeFlags = [ "DESTDIR=/" ];
>  
> +  preConfigure = ''

`PYTHON = python.interpreter;` instead of this preConfigure step is a bit nicer if that works.
And a comment explaining why this part is here would also be nice for people that look at this in the future.
