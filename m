From: "alesya-h" <alesya-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Package modem-manager-gui
Date: Fri, 26 Oct 2018 07:09:51 +0000
Message-ID: <48959.rc228424664@nixpkgs.nixlore.dev>
In-Reply-To: <48959.rc228423529@nixpkgs.nixlore.dev>
References: <48959@nixpkgs.nixlore.dev> <48959.rc228423529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48959#discussion_r228424664
X-GitHub-Login: alesya-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/perl-packages.nix b/pkgs/top-level/perl-packages.nix
> @@ -12389,7 +12389,7 @@ let
>        export PERL_MB_OPT="--install_base=$out --prefix=$out"
>        substituteInPlace Po4aBuilder.pm --replace "\$self->install_sets(\$self->installdirs)->{'bindoc'}" "'$out/share/man/man1'"
>      '';
> -    buildPhase = "perl Build.PL --install_base=$out; ./Build build";
> +    buildPhase = "perl Build.PL --install_base=$out --install_path=\"sbin=$out/bin\" --install_path=\"lib=$out/lib/perl5/site_perl\"; ./Build build ";

I don't know what `python.sitePackages` is. Without this change the package was broken - whenever you try to run it's executables the app can't find it's own packages. I copied this buildPhase from another perl package and it fixed that issue.
