From: "freeman42x" <freeman42x@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] AntTweakBar: init at 1.16
Date: Sat, 03 Feb 2018 07:08:34 +0000
Message-ID: <34540.rc165807552@nixpkgs.nixlore.dev>
In-Reply-To: <34540.rc165790060@nixpkgs.nixlore.dev>
References: <34540@nixpkgs.nixlore.dev> <34540.rc165790060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34540#discussion_r165807552
X-GitHub-Login: freeman42x
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/AntTweakBar/default.nix b/pkgs/development/libraries/AntTweakBar/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  name = "AntTweakBar-1.16";
> +
> +  buildInputs = [ unzip xlibs.libX11 mesa ];
> +
> +  src = fetchurl {
> +    url = "https://vorboss.dl.sourceforge.net/project/anttweakbar/AntTweakBar_116.zip";

I ran into this issue: https://github.com/NixOS/nix/issues/969#issuecomment-362786187
