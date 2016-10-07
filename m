From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] camingo-code: init at 1.0
Date: Fri, 07 Oct 2016 00:19:44 +0000
Message-ID: <19310.rc82311550@nixpkgs.nixlore.dev>
In-Reply-To: <19310.patch.18d7e2ac33db@nixpkgs.nixlore.dev>
References: <19310@nixpkgs.nixlore.dev> <19310.patch.18d7e2ac33db@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19310#discussion_r82311550
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/camingo-code/default.nix b/pkgs/data/fonts/camingo-code/default.nix
> @@ -0,0 +1,27 @@
> [...]
> +    mkdir -p $out/share/doc/${name}
> +    cp -v camingo-code/*.ttf $out/share/fonts/truetype/
> +    cp -v camingo-code/*.txt $out/share/doc/${name}/
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://www.myfonts.com/fonts/jan-fromm/camingo-code/;
> +    description = "CamingoCode is a monospaced typeface designed for source-code editors";

Per the guidelines, the description shouldn't contain the package name. I realize this is kind of a grey area, as the font name may be of particular interest, but in general it would belong in a `longDescription`; any description of the form "X is a Foo" is usually better as simply "A Foo".
