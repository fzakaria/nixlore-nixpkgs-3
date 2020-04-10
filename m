From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nerdfonts: make it easier to configure and build
Date: Fri, 10 Apr 2020 08:30:44 +0000
Message-ID: <84858.rc406660786@nixpkgs.nixlore.dev>
In-Reply-To: <84858.rc406614853@nixpkgs.nixlore.dev>
References: <84858@nixpkgs.nixlore.dev> <84858.rc406614853@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84858#discussion_r406660786
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/nerdfonts/default.nix b/pkgs/data/fonts/nerdfonts/default.nix
> @@ -1,35 +1,69 @@
> [...]
> -  buildInputs = [ which ];
> -  patchPhase = ''
> -    patchShebangs install.sh
> -    sed -i -e 's|font_dir="\$HOME/.local/share/fonts|font_dir="$out/share/fonts/truetype|g' install.sh
> +  nativeBuildInputs = [
> +    unzip
> +  ];
> +  sourceRoot = "/build";

OK, but because I'm using `srcs` and not `src`, I _have_ to set `sourceRoot` to something ( https://nixos.org/nixpkgs/manual/#ssec-unpack-phase ) . What should I put there if I want it to be compatible?
