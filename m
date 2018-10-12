From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termbox: init at 1.1.2
Date: Fri, 12 Oct 2018 16:44:52 +0000
Message-ID: <48261.rc224849278@nixpkgs.nixlore.dev>
In-Reply-To: <48261.patch.d6273e5161b8@nixpkgs.nixlore.dev>
References: <48261@nixpkgs.nixlore.dev> <48261.patch.d6273e5161b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48261#discussion_r224849278
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/termbox/default.nix b/pkgs/development/libraries/termbox/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  nativeBuildInputs = [ python3 ];
> +  configurePhase = "python3 ./waf configure --prefix=$out";
> +  buildPhase = "python3 ./waf build";
> +  installPhase = "python3 ./waf install --destdir=$out";
> +  meta = with stdenv.lib; {
> +    description = "Library for writing text-based user interfaces";
> +    license = licenses.mit;
> +    homepage = "https://github.com/nsf/termbox#readme";

Quotes around URLs are not necessary in nix.
