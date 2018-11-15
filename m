From: "jbgi" <jbgi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix help2man.postInstall syntax error under cygwin.
Date: Thu, 15 Nov 2018 16:06:33 +0000
Message-ID: <49836.rc233905633@nixpkgs.nixlore.dev>
In-Reply-To: <49836.rc233544180@nixpkgs.nixlore.dev>
References: <49836@nixpkgs.nixlore.dev> <49836.rc233544180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49836#discussion_r233905633
X-GitHub-Login: jbgi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/misc/help2man/default.nix b/pkgs/development/tools/misc/help2man/default.nix
> @@ -23,8 +23,9 @@ stdenv.mkDerivation rec {
>      cat > $out/bin/help2man <<EOF
>      #! $SHELL -e
>      export PERL5LIB=\''${PERL5LIB:+:}$gettext_perl
> -    ${stdenv.lib.optionalString stdenv.hostPlatform.isCygwin
> -        "export PATH=\''${PATH:+:}${gettext}/bin"}

fixed! thanks.
