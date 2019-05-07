From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] redeclipse: init at 1.6.0
Date: Tue, 07 May 2019 02:22:12 +0000
Message-ID: <60952.rc281440334@nixpkgs.nixlore.dev>
In-Reply-To: <60952.patch.c9ef9499a47d@nixpkgs.nixlore.dev>
References: <60952@nixpkgs.nixlore.dev> <60952.patch.c9ef9499a47d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60952#discussion_r281440334
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/redeclipse/default.nix b/pkgs/games/redeclipse/default.nix
> @@ -0,0 +1,53 @@
> [...]
> +
> +  src = fetchurl {
> +    url = "https://github.com/red-eclipse/base/releases/download/v1.6.0/redeclipse_1.6.0_nix.tar.bz2";
> +    sha256 = "0j98zk7nivdsap4y50dlqnql17hdila1ikvps6vicwaqb3l4gaa8";
> +  };
> +
> +  buildInputs = [
> +    curl ed pkgconfig libX11 zlib

Programs invoked during build like `pkgconfig` should go to `nativeBuildInputs`.
