From: "pmahoney" <pmahoney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] universal-ctags: include libiconv on darwin
Date: Mon, 02 Oct 2017 14:20:23 +0000
Message-ID: <29938.rc142151869@nixpkgs.nixlore.dev>
In-Reply-To: <29938.rc142029483@nixpkgs.nixlore.dev>
References: <29938@nixpkgs.nixlore.dev> <29938.rc142029483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29938#discussion_r142151869
X-GitHub-Login: pmahoney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/universal-ctags/default.nix b/pkgs/development/tools/misc/universal-ctags/default.nix
> @@ -12,7 +12,8 @@ stdenv.mkDerivation rec {
>    };
>  
>    nativeBuildInputs = [ pythonPackages.docutils ];
> -  buildInputs = [ autoreconfHook pkgconfig ];
> +  buildInputs = [ autoreconfHook pkgconfig ] ++
> +    (stdenv.lib.optional stdenv.isDarwin [ libiconv ]);

Ugh, thank you!
