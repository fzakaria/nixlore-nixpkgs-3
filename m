From: "carrotIndustries" <carrotIndustries@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] horizon: 20190716 -> 1.0.0
Date: Sat, 15 Feb 2020 23:17:44 +0000
Message-ID: <56497.rc379862177@nixpkgs.nixlore.dev>
In-Reply-To: <56497.rc268383894@nixpkgs.nixlore.dev>
References: <56497@nixpkgs.nixlore.dev> <56497.rc268383894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56497#discussion_r379862177
X-GitHub-Login: carrotIndustries
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/electronics/horizon-eda/default.nix b/pkgs/applications/science/electronics/horizon-eda/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +	buildInputs = [ pkgconfig sqlite libyamlcpp libuuid gnome3.gtkmm epoxy librsvg zeromq cppzmq glm libgit2 curl boost python3 opencascade ];
> +
> +	nativeBuildInputs = [ wrapGAppsHook ];
> +
> +	NIX_CFLAGS_COMPILE = "-I${opencascade}/include/oce";
> +
> +	installPhase = ''
> +		mkdir -p $out/bin

We now have an install target that also installs icons, desktop entry and such.
