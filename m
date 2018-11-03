From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add dhallPackages and add current Prelude
Date: Sat, 03 Nov 2018 15:30:36 +0000
Message-ID: <49116.rc230558771@nixpkgs.nixlore.dev>
In-Reply-To: <49116.patch.b4b9a3b7a3f3@nixpkgs.nixlore.dev>
References: <49116@nixpkgs.nixlore.dev> <49116.patch.b4b9a3b7a3f3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49116#discussion_r230558771
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/dhall-modules/prelude/v3.nix b/pkgs/development/dhall-modules/prelude/v3.nix
> @@ -0,0 +1,24 @@
> [...]
> +  phases = [ "unpackPhase" "installPhase" ];
> +
> +  installPhase = ''
> +    cp -r . $out
> +  '';
> +
> +  meta = {
> +    # TODO: https://github.com/dhall-lang/Prelude/issues/13

This should be unblocked now.  `dhall-lang` now has a BSD 3 license:

https://github.com/dhall-lang/dhall-lang/pull/264
