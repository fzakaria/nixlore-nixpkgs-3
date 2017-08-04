From: "mdorman" <mdorman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix emacs wrapper expression to honor bash array use
Date: Fri, 04 Aug 2017 11:53:11 +0000
Message-ID: <27921.rc131371921@nixpkgs.nixlore.dev>
In-Reply-To: <27921.rc131295121@nixpkgs.nixlore.dev>
References: <27921@nixpkgs.nixlore.dev> <27921.rc131295121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27921#discussion_r131371921
X-GitHub-Login: mdorman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/emacs/wrapper.nix b/pkgs/build-support/emacs/wrapper.nix
> @@ -80,7 +80,7 @@ stdenv.mkDerivation {
>         linkPath "$1" "share/emacs/site-lisp" "share/emacs/site-lisp"
>       }
>  
> -     for pkg in $requires; do
> +     for pkg in "''${requires[@]}"; do

An excellent suggestion.  Done!
