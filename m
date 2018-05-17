From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] ghc, haskell-infra: Improve cross-compilation
Date: Thu, 17 May 2018 23:49:10 +0000
Message-ID: <40642.rc189132217@nixpkgs.nixlore.dev>
In-Reply-To: <40642.patch.82a847a04b5e@nixpkgs.nixlore.dev>
References: <40642@nixpkgs.nixlore.dev> <40642.patch.82a847a04b5e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40642#discussion_r189132217
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/generic-builder.nix b/pkgs/development/haskell-modules/generic-builder.nix
> @@ -268,6 +278,28 @@ stdenv.mkDerivation ({
>      for f in "$packageConfDir/"*.conf; do
>        sed -i "s,dynamic-library-dirs: .*,dynamic-library-dirs: $dynamicLinksDir," $f
>      done
> +  '') + (optionalString (isCross && setupHaskellDepends != []) ''

Can you abstract this part out like https://github.com/NixOS/nixpkgs/pull/39735/files#diff-d65852670e35e11b4bd12ed1c634abce ? Fine to wait on separate derivations until #39735 to avoid controversy though :)
