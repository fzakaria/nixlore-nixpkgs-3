From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pkgconf: init at 1.5.4
Date: Tue, 20 Nov 2018 10:59:56 +0000
Message-ID: <50771.c440233106@nixpkgs.nixlore.dev>
In-Reply-To: <50771@nixpkgs.nixlore.dev>
References: <50771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50771#issuecomment-440233106
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you try reporting the broken website in their issue tracker?

On Tue, 20 Nov 2018, 10:46 Francesco Zanini <notifications@github.com wrote:

> *@zaninime* commented on this pull request.
> ------------------------------
>
> In pkgs/development/tools/misc/pkgconf/default.nix
> <https://github.com/NixOS/nixpkgs/pull/50771#discussion_r234931376>:
>
> > +    url = "https://git.dereferenced.org/pkgconf/pkgconf.git";
> +    rev = "74133eda31bc1ed5947b4a3a854001e320b6c1fe";
> +    sha256 = "159fxbwm5shz8p95jp28wrjvinlhmp42dy60pqg34psjn41wq1q4";
> +  };
> +
> +  buildInputs = [ automake autoconf libtool ];
> +
> +  preConfigurePhases = ["autogenPhase"];
> +
> +  autogenPhase = ''
> +    ./autogen.sh
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Package compiler and linker metadata toolkit";
> +    homepage = https://git.dereferenced.org/pkgconf/pkgconf;
>
> Any more concerns on this? The rest should be fixed.
>
> —
> You are receiving this because you commented.
> Reply to this email directly, view it on GitHub
> <https://github.com/NixOS/nixpkgs/pull/50771#discussion_r234931376>, or mute
> the thread
> <https://github.com/notifications/unsubscribe-auth/AArCYzse3eXNEuj1x5ml4LWe-4rDiLG1ks5uw89lgaJpZM4YpsVS>
> .
>
