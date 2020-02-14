From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] snipe-it: init at 4.8.0 + module
Date: Fri, 14 Feb 2020 09:38:53 +0000
Message-ID: <80037.rc379332593@nixpkgs.nixlore.dev>
In-Reply-To: <80037.rc379052133@nixpkgs.nixlore.dev>
References: <80037@nixpkgs.nixlore.dev> <80037.rc379052133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80037#discussion_r379332593
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/composer/fetchcomposer.nix b/pkgs/build-support/composer/fetchcomposer.nix
> @@ -0,0 +1,37 @@
> [...]
> +    # looking for isn't found.
> +    composer install -o
> +    mv vendor/ $out/
> +  '';
> +
> +  outputHashAlgo = "sha256";
> +  outputHashMode = "recursive";
> +  outputHash = sha256;

In that case we should file an upstream bug to composer2nix, right?
