From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pymol: init at 1.8.4
Date: Wed, 22 Feb 2017 00:22:44 +0000
Message-ID: <23007.rc102354827@nixpkgs.nixlore.dev>
In-Reply-To: <23007.patch.12b3b8ba6123@nixpkgs.nixlore.dev>
References: <23007@nixpkgs.nixlore.dev> <23007.patch.12b3b8ba6123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23007#discussion_r102354827
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/pymol/default.nix b/pkgs/applications/science/chemistry/pymol/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +python27Packages.buildPythonPackage {
> +  name = "pymol-${version}";
> +  src = fetchurl {
> +    url = "mirror://sourceforge/project/pymol/pymol/1.8/pymol-v1.8.4.0.tar.bz2";
> +    sha256 = "0yfj8g5yic9zz6f0bw2n8h6ifvgsn8qvhq84alixsi28wzppn55n";
> +  };
> +
> +  buildInputs = [ python27Packages.numpy glew freeglut libpng libxml2.dev tk freetype ];

Adding `libxml2` to `buildInputs` should automatically pull `libxml2.dev` as well.
