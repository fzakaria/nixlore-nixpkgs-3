From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] guile-gnome: fix build by building gwrap with guile-2.0
Date: Thu, 28 Sep 2017 12:00:52 +0000
Message-ID: <29836.rc141597540@nixpkgs.nixlore.dev>
In-Reply-To: <29836.patch.e805f6f65fd9@nixpkgs.nixlore.dev>
References: <29836@nixpkgs.nixlore.dev> <29836.patch.e805f6f65fd9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29836#discussion_r141597540
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/guile-modules/guile-gnome/default.nix b/pkgs/development/guile-modules/guile-gnome/default.nix
> @@ -1,58 +1,41 @@
> [...]
> -  name = "guile-gnome-platform-2.16.4";
> +  name = "${pname}-${version}";
> +  pname = "guile-gnome-platform";
> +  version = "2.16.4";
>  
>    src = fetchurl {
> -    url = "http://ftp.gnu.org/pub/gnu/guile-gnome/guile-gnome-platform/${name}.tar.gz";
> +    url = "http://ftp.gnu.org/pub/gnu/guile-gnome/${pname}/${name}.tar.gz";

Use `mirror://gnu/`.
