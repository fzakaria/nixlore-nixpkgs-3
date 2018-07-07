From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gsignond: init at 1.0.7
Date: Sat, 07 Jul 2018 11:17:49 +0000
Message-ID: <43133.rc200809769@nixpkgs.nixlore.dev>
In-Reply-To: <43133.rc200808988@nixpkgs.nixlore.dev>
References: <43133@nixpkgs.nixlore.dev> <43133.rc200808988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43133#discussion_r200809769
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gsignond/default.nix b/pkgs/development/libraries/gsignond/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +
> +  nativeBuildInputs = [ pkgconfig meson ninja gobjectIntrospection vala_0_34 ];
> +
> +  buildInputs = [ glib glib-networking sqlite ];
> +
> +  mesonFlags = [
> +    # Building documentation does not work in sandboxed environments
> +    "-D documentation=false"

hah I just saw that errors and was going to do exactly that.
