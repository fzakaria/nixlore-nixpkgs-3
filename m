From: "hax404" <hax404@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] qsstv: init 9.2.6
Date: Tue, 14 Aug 2018 21:00:50 +0000
Message-ID: <44323.rc210102129@nixpkgs.nixlore.dev>
In-Reply-To: <44323.rc207160987@nixpkgs.nixlore.dev>
References: <44323@nixpkgs.nixlore.dev> <44323.rc207160987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44323#discussion_r210102129
X-GitHub-Login: hax404
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/qsstv/default.nix b/pkgs/applications/misc/qsstv/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  buildInputs = [ qtbase openjpeg fftw libpulseaudio alsaLib hamlib libv4l
> +                  fftwFloat ];
> +
> +  installPhase = ''
> +    make INSTALL_ROOT=$out install
> +    install -D ${./qsstv.desktop} $out/share/applications/qsstv.desktop
> +    install -D qsstv/icons/qsstv.png $out/usr/share/pixmaps/qsstv.png
> +    substituteAll ${./qsstv.desktop} $out/share/applications/qsstv.desktop

Thanks for this information. I changed the files accordingly.
