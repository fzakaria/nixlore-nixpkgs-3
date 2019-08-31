From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mandelbulber: init at 2.20
Date: Sat, 31 Aug 2019 01:55:03 +0000
Message-ID: <66390.rc319707240@nixpkgs.nixlore.dev>
In-Reply-To: <66390.r282287686@nixpkgs.nixlore.dev>
References: <66390@nixpkgs.nixlore.dev> <66390.r282287686@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66390#discussion_r319707240
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/mandelbulber2/default.nix b/pkgs/applications/graphics/mandelbulber2/default.nix
> @@ -0,0 +1,51 @@
> [...]
> +        "$out/share/mandelbulber2/examples/Krzysztof Marczak collection - license Creative Commons (CC-BY 4.0)/Construct by Ectoplaz 2.fract" \
> +        "$out/share/mandelbulber2/data/mandelbulber_1.21_defaults.fract" \
> +        "$out/share/doc/mandelbulber2/NEWS"; do
> +      substituteInPlace "$f" --replace "/usr" "$out"
> +    done
> +  '';
> +
> +  meta = {

-> `meta = with lib; {`, then you can drop `stdenv.lib` usage within this attribute set.
