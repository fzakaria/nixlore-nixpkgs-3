From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Add passthru.updateScript to gnome pkgs
Date: Sat, 04 May 2019 15:19:30 +0000
Message-ID: <60198.rc280985094@nixpkgs.nixlore.dev>
In-Reply-To: <60198.rc280984077@nixpkgs.nixlore.dev>
References: <60198@nixpkgs.nixlore.dev> <60198.rc280984077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60198#discussion_r280985094
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libwnck/default.nix b/pkgs/development/libraries/libwnck/default.nix
> @@ -21,8 +18,16 @@ stdenv.mkDerivation rec {
>  
>    configureFlags = [ "--disable-introspection" ]; # not needed anywhere AFAIK
>  
> +  passthru = {
> +    updateScript = gnome3.updateScript {
> +      packageName = pname;
> +    };

Oh oops. I tried to avoid updating old version, but here the old file is called `default.nix`.
