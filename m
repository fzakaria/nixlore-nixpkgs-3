From: "gabesoft" <gabesoft@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] camingo-code: init at 1.0
Date: Fri, 07 Oct 2016 00:07:19 +0000
Message-ID: <19310.rc82310430@nixpkgs.nixlore.dev>
In-Reply-To: <19310.rc82307691@nixpkgs.nixlore.dev>
References: <19310@nixpkgs.nixlore.dev> <19310.rc82307691@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19310#discussion_r82310430
X-GitHub-Login: gabesoft
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/camingo-code/default.nix b/pkgs/data/fonts/camingo-code/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  installPhase = ''
> +    mkdir -p $out/share/fonts/truetype
> +    mkdir -p $out/share/doc/${name}
> +    cp -v camingo-code/*.ttf $out/share/fonts/truetype/
> +    cp -v camingo-code/*.txt $out/share/doc/${name}/
> +  '';
> +
> +  meta = with stdenv.lib; {

There doesn't seem to be an entry for this license (http://creativecommons.org/licenses/by-nd/3.0) in licenses.nix. Should I add it there?
