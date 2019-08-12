From: "typetetris" <typetetris@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bacula: fix cross compiling for armv7l
Date: Mon, 12 Aug 2019 20:37:19 +0000
Message-ID: <66386.rc313117065@nixpkgs.nixlore.dev>
In-Reply-To: <66386.rc312592777@nixpkgs.nixlore.dev>
References: <66386@nixpkgs.nixlore.dev> <66386.rc312592777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66386#discussion_r313117065
X-GitHub-Login: typetetris
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/bacula/default.nix b/pkgs/tools/backup/bacula/default.nix
> @@ -18,7 +18,9 @@ stdenv.mkDerivation rec {
>      "--with-logdir=/var/log/bacula"
>      "--with-working-dir=/var/lib/bacula"
>      "--mandir=\${out}/share/man"
> -  ];
> +  ] ++ (if stdenv.buildPlatform != stdenv.hostPlatform then [

used that now
