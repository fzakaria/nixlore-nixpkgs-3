From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gubbi-font: init at 1.3
Date: Wed, 18 Dec 2019 07:28:23 +0000
Message-ID: <75761.rc359190665@nixpkgs.nixlore.dev>
In-Reply-To: <75761.patch.cad12aee9bcb@nixpkgs.nixlore.dev>
References: <75761@nixpkgs.nixlore.dev> <75761.patch.cad12aee9bcb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75761#discussion_r359190665
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/gubbi/default.nix b/pkgs/data/fonts/gubbi/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  dontConfigure = true;
> +
> +  preBuild = "patchShebangs generate.pe";
> +
> +  installPhase = "install -Dm444 -t $out/share/fonts/truetype/ Gubbi.ttf";
> +
> +  meta = with stdenv.lib; {

Can you add `meta.homepage` too?
