From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ripasso-cursive: init unstable at 2019-08-27
Date: Sat, 24 Aug 2019 17:28:53 +0000
Message-ID: <67402.rc317369134@nixpkgs.nixlore.dev>
In-Reply-To: <67402.patch.2d36aa63fdf5@nixpkgs.nixlore.dev>
References: <67402@nixpkgs.nixlore.dev> <67402.patch.2d36aa63fdf5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67402#discussion_r317369134
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/ripasso/cursive.nix b/pkgs/tools/security/ripasso/cursive.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  nativeBuildInputs = [ pkgconfig ];
> +  buildInputs = [
> +    ncurses python3 openssl libgpgerror gpgme xorg.libxcb
> +  ];
> +  meta = with stdenv.lib; {
> +    description = "A simple password manager written in Rust";
> +    homepage = https://github.com/cortex/ripasso;

We have an open RFC for deprecating the URL syntax that is likely to pass, so this should be a string.
