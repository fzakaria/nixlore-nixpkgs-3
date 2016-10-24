From: "KoviRobi" <KoviRobi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] XTerm: fix app-defaults, fixes menu options
Date: Mon, 24 Oct 2016 19:19:27 +0000
Message-ID: <19818.rc84763015@nixpkgs.nixlore.dev>
In-Reply-To: <19818.rc84760696@nixpkgs.nixlore.dev>
References: <19818@nixpkgs.nixlore.dev> <19818.rc84760696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19818#discussion_r84763015
X-GitHub-Login: KoviRobi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xterm/default.nix b/pkgs/applications/misc/xterm/default.nix
> @@ -30,6 +30,7 @@ stdenv.mkDerivation rec {
>      "--enable-luit"
>      "--enable-mini-luit"
>      "--with-tty-group=tty"
> +    "--with-app-defaults=$(out)/lib/X11/app-defaults"

This is just the installation directory, the XAPPLRESDIR is for X11 code, not for XTerm code. I think this is not necessary, strictly speaking, but I thought explicit is better because autoconf should make it /usr/X11/lib/app-defaults or some other system wide directory, but doesn't for simplicity. But who knows, that might change at which point this line might be necessary
