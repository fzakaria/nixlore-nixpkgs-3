From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add Xerox Phaser P3250 cups driver
Date: Mon, 20 Apr 2020 03:28:25 +0000
Message-ID: <80202.rc411069049@nixpkgs.nixlore.dev>
In-Reply-To: <80202.patch.7baa4186e3ae@nixpkgs.nixlore.dev>
References: <80202@nixpkgs.nixlore.dev> <80202.patch.7baa4186e3ae@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80202#discussion_r411069049
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/cups/drivers/xerox/xerox-phaser-p3250.nix b/pkgs/misc/cups/drivers/xerox/xerox-phaser-p3250.nix
> @@ -0,0 +1,87 @@
> [...]
> +    install -Dm755 pscms rastertosamsung* smfpautoconf $out/lib/cups/filter/
> +    install -Dm755 libscmssc.so libscmssf.so $out/lib/
> +    popd
> +
> +    GLOBIGNORE=*.so
> +    for exe in $out/lib/cups/**/*; do
> +      echo "Patching $exe"
> +      patchelf \

We usually suggest people to try `autoPatchelfHook` instead of manual calls to patchelf.
