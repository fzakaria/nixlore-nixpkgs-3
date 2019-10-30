From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] R: Add enableShared/enableStatic arguments
Date: Wed, 30 Oct 2019 10:45:25 +0000
Message-ID: <72058.rc340543003@nixpkgs.nixlore.dev>
In-Reply-To: <72058.rc340523140@nixpkgs.nixlore.dev>
References: <72058@nixpkgs.nixlore.dev> <72058.rc340523140@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72058#discussion_r340543003
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/R/default.nix b/pkgs/applications/science/math/R/default.nix
> @@ -33,6 +36,10 @@ stdenv.mkDerivation rec {
>      substituteInPlace configure --replace "-install_name libR.dylib" "-install_name $out/lib/R/lib/libR.dylib"
>    '';
>  
> +  # `null` only to not trigger mass rebuilds; on next change of this derivation,
> +  # simply change to `dontDisableStatic = static`.
> +  dontDisableStatic = if static then true else null;

OK, done.
