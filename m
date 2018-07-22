From: "mpickering" <mpickering@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] futhark: init at 0.6.2
Date: Sun, 22 Jul 2018 11:08:17 +0000
Message-ID: <43865.rc204236388@nixpkgs.nixlore.dev>
In-Reply-To: <43865.rc204184036@nixpkgs.nixlore.dev>
References: <43865@nixpkgs.nixlore.dev> <43865.rc204184036@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43865#discussion_r204236388
X-GitHub-Login: mpickering
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/futhark/package.nix b/pkgs/development/compilers/futhark/package.nix
> @@ -0,0 +1,49 @@
> [...]
> +, test-framework-hunit, test-framework-quickcheck2, text
> +, th-lift-instances, transformers, vector, vector-binary-instances
> +, zlib
> +}:
> +mkDerivation {
> +  pname = "futhark";
> +  version = "0.6.2";
> +  src = /nix/store/5n2kpq21b3hm0yfr7wsinh5v24y81s98-source;

Why not take the `src` as an argument? This is too ugly.
