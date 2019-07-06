From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] galario: init at 1.2.1
Date: Sat, 06 Jul 2019 14:00:57 +0000
Message-ID: <63853.rc300832172@nixpkgs.nixlore.dev>
In-Reply-To: <63853.rc298322964@nixpkgs.nixlore.dev>
References: <63853@nixpkgs.nixlore.dev> <63853.rc298322964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63853#discussion_r300832172
X-GitHub-Login: JohnAZoidberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/astronomy/galario/default.nix b/pkgs/applications/science/astronomy/galario/default.nix
> @@ -0,0 +1,75 @@
> [...]
> +
> +  checkInputs = stdenv.lib.optional enablePython pythonPackages.scipy;
> +
> +  sourceRoot = "${name}";
> +
> +  preConfigure = ''
> +    mkdir -p build/external/src/
> +    cp -r ../GreatCMakeCookOff-2.1.9 build/external/src/GreatCMakeCookOff

Feel free to apply that patch. Or ask for explanation :)
