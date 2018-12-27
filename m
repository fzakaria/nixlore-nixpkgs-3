From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] paperless: add package and service
Date: Thu, 27 Dec 2018 14:45:10 +0000
Message-ID: <44086.rc244165802@nixpkgs.nixlore.dev>
In-Reply-To: <44086.patch.0231273a5768@nixpkgs.nixlore.dev>
References: <44086@nixpkgs.nixlore.dev> <44086.patch.0231273a5768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44086#discussion_r244165802
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/office/paperless/default.nix b/pkgs/applications/office/paperless/default.nix
> @@ -0,0 +1,170 @@
> [...]
> +      cp $src/LICENSE $srcDir
> +    '';
> +
> +    patchPhase = ''
> +      # Remove pytest command arguments for pytest_xdist, which is broken in nixpkgs
> +      sed -i 's/ -n auto//' $srcDir/setup.cfg
> +
> +      # Skip failing test (see Paperless pull request 450)

Please put the URL instead of "Paperless pull request 450". Or even better: How about applying https://github.com/danielquinn/paperless/commit/7b4785bdb922c19bda37ea815624d62de528eff6.patch as a patch?
