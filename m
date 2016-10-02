From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pass: add procps dep only on linux
Date: Sun, 02 Oct 2016 16:56:59 +0000
Message-ID: <19165.rc81473288@nixpkgs.nixlore.dev>
In-Reply-To: <19165.rc81473236@nixpkgs.nixlore.dev>
References: <19165@nixpkgs.nixlore.dev> <19165.rc81473236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19165#discussion_r81473288
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pass/default.nix b/pkgs/tools/security/pass/default.nix
> @@ -68,11 +68,11 @@ stdenv.mkDerivation rec {
> [...]
>      gnupg
>      gnused
> -    procps
>      pwgen
>      tree
>      which
> -  ] ++ ifEnable x11Support [ dmenu xclip xdotool ]);
> +  ] ++ stdenv.lib.optional stdenv.isLinux procps

Forget the `[procps]` stuff - I always get confused with `optional` and `optionals`
