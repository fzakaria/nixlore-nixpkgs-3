From: "yurrriq" <yurrriq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lilypond: add openlilylib-fonts and lilypond-with-fonts
Date: Mon, 06 Mar 2017 08:23:24 +0000
Message-ID: <23548.rc104361554@nixpkgs.nixlore.dev>
In-Reply-To: <23548.patch.f497421e148d@nixpkgs.nixlore.dev>
References: <23548@nixpkgs.nixlore.dev> <23548.patch.f497421e148d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23548#discussion_r104361554
X-GitHub-Login: yurrriq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/lilypond/with-fonts.nix b/pkgs/misc/lilypond/with-fonts.nix
> @@ -0,0 +1,28 @@
> [...]
> +      lndir -silent ${lilypond}/lib $out/lib
> +      install -m755 -d $out/share
> +      lndir -silent ${lilypond}/share $out/share
> +
> +      install -m755 -Dt $out/bin ${lilypond}/bin/*
> +
> +      for p in $out/bin/*; do
> +        substituteInPlace $p --replace "exec -a ${lilypond}" "exec -a $out"

This works, but feels very hackish. The `lilypond` binary seems to look for fonts in `../share/lilypond/${lilypond.version}/fonts` so simply symlinking the original, doesn't work.
