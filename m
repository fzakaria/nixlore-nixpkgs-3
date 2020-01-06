From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] navilu-font: init at 1.2
Date: Mon, 06 Jan 2020 03:26:39 +0000
Message-ID: <76525.rc363147208@nixpkgs.nixlore.dev>
In-Reply-To: <76525.patch.0343b0c4398a@nixpkgs.nixlore.dev>
References: <76525@nixpkgs.nixlore.dev> <76525.patch.0343b0c4398a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76525#discussion_r363147208
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/navilu/default.nix b/pkgs/data/fonts/navilu/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  dontConfigure = true;
> +
> +  preBuild = "patchShebangs generate.pe";
> +
> +  installPhase = "install -Dm444 -t $out/share/fonts/truetype/ Navilu.ttf";
> +
> +  meta = with stdenv.lib; src.meta // {

What's the purpose of using src.meta here?
