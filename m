From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: include dylibs for darwin build
Date: Tue, 04 Apr 2017 21:18:28 +0000
Message-ID: <24637.rc109779921@nixpkgs.nixlore.dev>
In-Reply-To: <24637.patch.9896cf102896@nixpkgs.nixlore.dev>
References: <24637@nixpkgs.nixlore.dev> <24637.patch.9896cf102896@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24637#discussion_r109779921
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/gcc/5/default.nix b/pkgs/development/compilers/gcc/5/default.nix
> @@ -237,10 +237,16 @@ stdenv.mkDerivation ({
>  
>    # This should kill all the stdinc frameworks that gcc and friends like to
>    # insert into default search paths.
> -  prePatch = if stdenv.isDarwin then ''
> +  prePatch = stdenv.lib.optionalString stdenv.isDarwin ''

By making it into `optionalString` instead of `if ... then ... else null`, you actually change the hash on Linux 😄
