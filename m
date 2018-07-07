From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] gsignond: init at 1.0.7
Date: Sat, 07 Jul 2018 11:14:33 +0000
Message-ID: <43133.rc200809718@nixpkgs.nixlore.dev>
In-Reply-To: <43133.rc200808988@nixpkgs.nixlore.dev>
References: <43133@nixpkgs.nixlore.dev> <43133.rc200808988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43133#discussion_r200809718
X-GitHub-Login: jtojnar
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

You will also need to add `glibcLocales` to `nativeBuildInputs` and `LC_ALL = "en_US.UTF-8";` to the attribute to prevent weird encoding error during docs build.
