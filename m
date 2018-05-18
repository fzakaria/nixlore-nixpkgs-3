From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] ghc, haskell-infra: Improve cross-compilation
Date: Fri, 18 May 2018 06:18:32 +0000
Message-ID: <40642.rc189172068@nixpkgs.nixlore.dev>
In-Reply-To: <40642.rc189132217@nixpkgs.nixlore.dev>
References: <40642@nixpkgs.nixlore.dev> <40642.rc189132217@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40642#discussion_r189172068
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -268,6 +278,28 @@ stdenv.mkDerivation ({
>      for f in "$packageConfDir/"*.conf; do
>        sed -i "s,dynamic-library-dirs: .*,dynamic-library-dirs: $dynamicLinksDir," $f
>      done
> +  '') + (optionalString (isCross && setupHaskellDepends != []) ''

I thought about it, but I kept the `Setup.hs` changes out of this diff on purpose.
