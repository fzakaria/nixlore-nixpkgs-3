From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnumake: disable subsecond mtime on darwin
Date: Sun, 02 Dec 2018 22:50:16 +0000
Message-ID: <51408.rc238118615@nixpkgs.nixlore.dev>
In-Reply-To: <51408.patch.26de2d17809f@nixpkgs.nixlore.dev>
References: <51408@nixpkgs.nixlore.dev> <51408.patch.26de2d17809f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51408#discussion_r238118615
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/build-managers/gnumake/4.2/default.nix b/pkgs/development/tools/build-managers/gnumake/4.2/default.nix
> @@ -27,7 +27,8 @@ stdenv.mkDerivation {
>    nativeBuildInputs = stdenv.lib.optionals guileSupport [ pkgconfig ];
>    buildInputs = stdenv.lib.optionals guileSupport [ guile ];
>  
> -  configureFlags = stdenv.lib.optional guileSupport "--with-guile";
> +  configureFlags = stdenv.lib.optional guileSupport "--with-guile"
> +    ++ stdenv.lib.optional stdenv.isDarwin "ac_cv_struct_st_mtim_nsec=no";

Should this maybe carry a comment, when it should safe to re-enable this feature again?
i.e. a while after `10.13`?
