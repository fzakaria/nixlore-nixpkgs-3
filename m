From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: include dylibs for darwin build
Date: Tue, 04 Apr 2017 21:19:32 +0000
Message-ID: <24637.rc109780159@nixpkgs.nixlore.dev>
In-Reply-To: <24637.rc109779921@nixpkgs.nixlore.dev>
References: <24637@nixpkgs.nixlore.dev> <24637.rc109779921@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24637#discussion_r109780159
X-GitHub-Login: LnL7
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

Yes, but the builder also changed so I think it doesn't really matter.
