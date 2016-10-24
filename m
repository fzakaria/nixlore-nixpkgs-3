From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] XTerm: fix app-defaults, fixes menu options
Date: Mon, 24 Oct 2016 19:07:39 +0000
Message-ID: <19818.rc84760696@nixpkgs.nixlore.dev>
In-Reply-To: <19818.patch.016d6eaa9d6e@nixpkgs.nixlore.dev>
References: <19818@nixpkgs.nixlore.dev> <19818.patch.016d6eaa9d6e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19818#discussion_r84760696
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/xterm/default.nix b/pkgs/applications/misc/xterm/default.nix
> @@ -30,6 +30,7 @@ stdenv.mkDerivation rec {
>      "--enable-luit"
>      "--enable-mini-luit"
>      "--with-tty-group=tty"
> +    "--with-app-defaults=$(out)/lib/X11/app-defaults"

So this option is not respected, or we do have to set `XAPPLRESDIR` below?
