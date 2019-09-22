From: "rileyinman" <rileyinman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] iosevka: Simplify custom build process
Date: Sun, 22 Sep 2019 17:53:16 +0000
Message-ID: <69219.rc326912403@nixpkgs.nixlore.dev>
In-Reply-To: <69219.rc326893666@nixpkgs.nixlore.dev>
References: <69219@nixpkgs.nixlore.dev> <69219.rc326893666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69219#discussion_r326912403
X-GitHub-Login: rileyinman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/fonts/iosevka/default.nix b/pkgs/data/fonts/iosevka/default.nix
> @@ -1,83 +1,60 @@
> [...]
> -    (name: value: "mkdir -p node_modules/${name}\n cp -r ${value.outPath}/lib/node_modules/. node_modules")
> -    nodePackages);
> -in
> +  inherit (src) version;
>  
> -stdenv.mkDerivation {
> -  inherit name pname version src;
> +  src = nodePackages."iosevka-https://github.com/be5invis/Iosevka/archive/v2.3.0.tar.gz";

That wouldn't work, since the version attribute is pulled from the `src` attribute (line 27). I could change that, but the json value would still have to be bumped in parallel
