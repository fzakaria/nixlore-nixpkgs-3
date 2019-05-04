From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: Add passthru.updateScript to gnome pkgs
Date: Sat, 04 May 2019 14:43:57 +0000
Message-ID: <60198.rc280984077@nixpkgs.nixlore.dev>
In-Reply-To: <60198.patch.06fad89bd606@nixpkgs.nixlore.dev>
References: <60198@nixpkgs.nixlore.dev> <60198.patch.06fad89bd606@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60198#discussion_r280984077
X-GitHub-Login: jtojnar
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

This is actually an unmaintained version branch of `libwnck` so `updateScript` is pointless here. Will need to carry out https://github.com/NixOS/nixpkgs/issues/40015, but that is a separate issue.
