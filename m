From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libtermkey: compile with unibilium
Date: Wed, 04 Dec 2019 14:19:33 +0000
Message-ID: <74801.rc353769350@nixpkgs.nixlore.dev>
In-Reply-To: <74801.patch.2ebb5ef3c103@nixpkgs.nixlore.dev>
References: <74801@nixpkgs.nixlore.dev> <74801.patch.2ebb5ef3c103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74801#discussion_r353769350
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libtermkey/default.nix b/pkgs/development/libraries/libtermkey/default.nix
> @@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
>      ++ stdenv.lib.optional stdenv.isDarwin "LIBTOOL=${libtool}/bin/libtool";
>  
>    nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [ libtool ncurses ];
> +  buildInputs = [ libtool ncurses unibilium ];

`libtool` should probably be moved to `nativeBuildInputs`
