From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] samba: fix darwin build
Date: Fri, 17 May 2019 13:57:51 +0000
Message-ID: <59795.rc285137728@nixpkgs.nixlore.dev>
In-Reply-To: <59795.patch.b172ff55e3da@nixpkgs.nixlore.dev>
References: <59795@nixpkgs.nixlore.dev> <59795.patch.b172ff55e3da@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59795#discussion_r285137728
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/samba/4.x.nix b/pkgs/servers/samba/4.x.nix
> @@ -70,6 +75,7 @@ stdenv.mkDerivation rec {
>        "--enable-fhs"
>        "--sysconfdir=/etc"
>        "--localstatedir=/var"
> +      "--disable-rpath"

should this be behind a `optional stdenv.isDarwin`?
