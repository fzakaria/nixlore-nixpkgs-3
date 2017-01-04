From: "acowley" <acowley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mu: allow gtk-free builds
Date: Wed, 04 Jan 2017 22:49:38 +0000
Message-ID: <21658.rc94682193@nixpkgs.nixlore.dev>
In-Reply-To: <21658.rc94679153@nixpkgs.nixlore.dev>
References: <21658@nixpkgs.nixlore.dev> <21658.rc94679153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21658#discussion_r94682193
X-GitHub-Login: acowley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/mu/default.nix b/pkgs/tools/networking/mu/default.nix
> @@ -28,8 +28,12 @@ stdenv.mkDerivation rec {
>  
>    # Install mug and msg2pdf
>    postInstall = ''
> -    cp -v toys/msg2pdf/msg2pdf $out/bin/
> -    cp -v toys/mug/mug $out/bin/
> +    if [ -f toys/msg2pdf/msg2pdf ]; then
> +      cp -v toys/msg2pdf/msg2pdf $out/bin/

I usually prefer to avoid the expected-to-fail option, but if `|| true` is a nixpkgs idiom, then we can do that. The larger point, though, is that this was previously guarded behind a nix conditional that was removed. I hope this patch is a temporary fix until equivalent logic can be replaced.
