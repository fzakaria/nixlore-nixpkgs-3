From: "lopsided98" <lopsided98@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gts: propagate glib
Date: Tue, 10 Dec 2019 22:12:20 +0000
Message-ID: <68084.rc356306162@nixpkgs.nixlore.dev>
In-Reply-To: <68084.rc356304805@nixpkgs.nixlore.dev>
References: <68084@nixpkgs.nixlore.dev> <68084.rc356304805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68084#discussion_r356306162
X-GitHub-Login: lopsided98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gts/default.nix b/pkgs/development/libraries/gts/default.nix
> @@ -10,11 +10,14 @@ stdenv.mkDerivation rec {
> [...]
> -  buildInputs = [ glib gettext ];
> +  nativeBuildInputs = [ pkgconfig autoreconfHook ];
> +  buildInputs = [ gettext ];
> +  propagatedBuildInputs = [ glib ];
>  
>    doCheck = false; # fails with "permission denied"
>  
> +  outputs = [ "bin" "dev" "out" ];

ok, fixed
