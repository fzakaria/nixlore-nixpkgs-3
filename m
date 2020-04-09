From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nerdfonts: make it easier to configure and build
Date: Thu, 09 Apr 2020 23:28:30 +0000
Message-ID: <84858.rc406530593@nixpkgs.nixlore.dev>
In-Reply-To: <84858.patch.8771aa83b0cc@nixpkgs.nixlore.dev>
References: <84858@nixpkgs.nixlore.dev> <84858.patch.8771aa83b0cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84858#discussion_r406530593
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nerdfonts/default.nix b/pkgs/data/fonts/nerdfonts/default.nix
> @@ -1,35 +1,69 @@
> [...]
> -    patchShebangs install.sh
> -    sed -i -e 's|font_dir="\$HOME/.local/share/fonts|font_dir="$out/share/fonts/truetype|g' install.sh
> +  nativeBuildInputs = [
> +    unzip
> +  ];
> +  sourceRoot = "/build";
> +  buildPhase = ''
> +    echo selected fonts are ${toString selectedFonts}

```suggestion
    echo "selected fonts are ${toString selectedFonts}"
```
