From: "pSub" <pSub@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urxvt: add vtwheel extension
Date: Thu, 01 Dec 2016 13:33:13 +0000
Message-ID: <20805.rc90446408@nixpkgs.nixlore.dev>
In-Reply-To: <20805.patch.5c0367ee5b80@nixpkgs.nixlore.dev>
References: <20805@nixpkgs.nixlore.dev> <20805.patch.5c0367ee5b80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20805#discussion_r90446408
X-GitHub-Login: pSub
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/rxvt_unicode-plugins/urxvt-vtwheel.nix b/pkgs/applications/misc/rxvt_unicode-plugins/urxvt-vtwheel.nix
> @@ -0,0 +1,27 @@
> [...]
> +    sed -i 's|#! perl|#! ${perl}/bin/perl|g' vtwheel
> +    mkdir -p $out/lib/urxvt/perl
> +    cp vtwheel $out/lib/urxvt/perl
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Pass mouse wheel commands to secondary screens (screen, less, nano, etc)";
> +    homepage = "https://aur.archlinux.org/packages/urxvt-vtwheel";

Nitpick: You don't need quotes around URLs.
