From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ladspaPlugins: 0.4.15 -> 0.4.17
Date: Wed, 02 Nov 2016 12:40:40 +0000
Message-ID: <20058.rc86131598@nixpkgs.nixlore.dev>
In-Reply-To: <20058.patch.efcfcfc789bd@nixpkgs.nixlore.dev>
References: <20058@nixpkgs.nixlore.dev> <20058.patch.efcfcfc789bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20058#discussion_r86131598
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ladspa-plugins/default.nix b/pkgs/applications/audio/ladspa-plugins/default.nix
> @@ -1,22 +1,29 @@
> [...]
> -  buildInputs = [fftw ladspaH pkgconfig];
>  
> -  postInstall =
> -    ''
> -      mkdir -p $out/share/ladspa/
> -      ln -sv $out/lib/ladspa $out/share/ladspa/lib
> -    '';
> +  buildInputs = [ autoreconfHook fftw ladspaH libxml2 pkgconfig perl perlPackages.XMLParser ];

you can remove perl (also the function parameter in the top) and use perlPackages.perl instead. That way we can guarantee the same perl is used.
