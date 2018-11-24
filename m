From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git: wrap git-credential-netrc to set PERL5LIB
Date: Sat, 24 Nov 2018 19:47:24 +0000
Message-ID: <50992.rc236052016@nixpkgs.nixlore.dev>
In-Reply-To: <50992.patch.fd750b098383@nixpkgs.nixlore.dev>
References: <50992@nixpkgs.nixlore.dev> <50992.patch.fd750b098383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50992#discussion_r236052016
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/git-and-tools/git/default.nix b/pkgs/applications/version-management/git-and-tools/git/default.nix
> @@ -178,6 +177,11 @@ stdenv.mkDerivation {
>        for i in ${builtins.toString perlLibs}; do
>          gitperllib=$gitperllib:$i/lib/perl5/site_perl
>        done
> +
> +      ln -s "$out/share/git/contrib/credential/netrc/git-credential-netrc" $out/bin/
> +      wrapProgram $out/bin/git-credential-netrc \
> +                  --set PERL5LIB "$gitperllib"

Thanks!

https://nixos.org/nixpkgs/manual/#ssec-stdenv-functions says "wrapProgram is a convenience function you probably want to use most of the time." I'm new to nixpkgs - could you explain why you'd prefer makeWrapper here?
