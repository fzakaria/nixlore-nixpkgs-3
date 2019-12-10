From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gts: propagate glib
Date: Tue, 10 Dec 2019 22:09:04 +0000
Message-ID: <68084.rc356304805@nixpkgs.nixlore.dev>
In-Reply-To: <68084.patch.08541e2e4a0e@nixpkgs.nixlore.dev>
References: <68084@nixpkgs.nixlore.dev> <68084.patch.08541e2e4a0e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68084#discussion_r356304805
X-GitHub-Login: jtojnar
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

we typically add outputs right after `pname` & `version`, so it is immediately obvious what is built. See https://discourse.nixos.org/t/document-attribute-ordering-in-package-expressions/4887
