From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] webkitgtk: cleanups
Date: Thu, 05 Dec 2019 13:36:20 +0000
Message-ID: <75043.rc354315646@nixpkgs.nixlore.dev>
In-Reply-To: <75043.patch.c2ba06d09f8f@nixpkgs.nixlore.dev>
References: <75043@nixpkgs.nixlore.dev> <75043.patch.c2ba06d09f8f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75043#discussion_r354315646
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/webkitgtk/default.nix b/pkgs/development/libraries/webkitgtk/default.nix
> @@ -40,54 +77,97 @@ stdenv.mkDerivation rec {
> [...]
>    propagatedBuildInputs = [
> -    libsoup gtk3
> +    gtk3
> +    libsoup
>    ];
>  
> -  outputs = [ "out" "dev" ];
> +  postPatch = ''

Could we move this even lower?
