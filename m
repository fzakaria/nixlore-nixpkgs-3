From: "lightbulbjim" <lightbulbjim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: fix build
Date: Wed, 07 Aug 2019 04:42:58 +0000
Message-ID: <66229.rc311366344@nixpkgs.nixlore.dev>
In-Reply-To: <66229.patch.f349b792ca50@nixpkgs.nixlore.dev>
References: <66229@nixpkgs.nixlore.dev> <66229.patch.f349b792ca50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66229#discussion_r311366344
X-GitHub-Login: lightbulbjim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/calibre/default.nix b/pkgs/applications/misc/calibre/default.nix
> @@ -49,8 +49,7 @@ stdenv.mkDerivation rec {
>    ]);
>  
>    qtWrapperArgs = [
> -    "--prefix PYTHONPATH: $PYTHONPATH"
> -    "--prefix PATH: ${poppler_utils.out}/bin}"
> +    "--prefix PATH : ${poppler_utils.out}/bin}"

What is the `}` after `bin` for?
