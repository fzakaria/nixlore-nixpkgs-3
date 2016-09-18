From: "dudebout" <dudebout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Emacs cleanup
Date: Sun, 18 Sep 2016 19:11:41 +0000
Message-ID: <18730.rc79312972@nixpkgs.nixlore.dev>
In-Reply-To: <18730.rc79307261@nixpkgs.nixlore.dev>
References: <18730@nixpkgs.nixlore.dev> <18730.rc79307261@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18730#discussion_r79312972
X-GitHub-Login: dudebout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/emacs/default.nix b/pkgs/applications/editors/emacs/default.nix
> @@ -67,11 +61,17 @@ stdenv.mkDerivation rec {
> [...]
> +    ./autogen.sh
> +  '' + lib.optionalString srcLocal ''
>      find . -name '*.elc' -delete
> +  '' + ''
> +    substituteInPlace lisp/international/mule-cmds.el \
> +      --replace /usr/share/locale ${gettext}/share/locale
> +
> +    for i in Makefile.in {src,lib-src,leim}/Makefile.in; do

Very good idea. That will make sure that all the Makefile.in that actually need it are covered. The following ones are currently not patched despite using /bin/pwd:
- ./Makefile.in
- ./nextstep/Makefile.in
- ./nt/Makefile.in

The following ones are patched but are not using /bin/pwd:
- leim/Makefile.in
- src/Makefile.in
