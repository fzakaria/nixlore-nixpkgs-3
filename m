From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] cinnamon.cinnamon-screensaver: init at 4.4.0
Date: Fri, 28 Aug 2020 18:08:32 +0000
Message-ID: <86069.rc479460150@nixpkgs.nixlore.dev>
In-Reply-To: <86069.rc415371082@nixpkgs.nixlore.dev>
References: <86069@nixpkgs.nixlore.dev> <86069.rc415371082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86069#discussion_r479460150
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/iso-flags/default.nix b/pkgs/data/icons/iso-flags/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +  buildPhase = ''
> +    make ${stdenv.lib.escapeShellArgs targets}
> +  '';
> +  
> +  installPhase = ''
> +    mkdir -p $out/share
> +    mv build $out/share/iso-flags
> +  '';

Ideally, we would open a PR adding the install target to https://github.com/joielechong/iso-country-flags-svg-collection/blob/master/Makefile
