From: "vyp" <vyp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gmime3: init; notmuch: use gmime3
Date: Sat, 16 Sep 2017 01:53:23 +0000
Message-ID: <29439.rc139275362@nixpkgs.nixlore.dev>
In-Reply-To: <29439.patch.04e97f98685b@nixpkgs.nixlore.dev>
References: <29439@nixpkgs.nixlore.dev> <29439.patch.04e97f98685b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29439#discussion_r139275362
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gmime/3.nix b/pkgs/development/libraries/gmime/3.nix
> @@ -0,0 +1,27 @@
> [...]
> +  nativeBuildInputs = [ pkgconfig gobjectIntrospection ];
> +  propagatedBuildInputs = [ glib gpgme zlib libidn ];
> +
> +  configureFlags = [ "--enable-introspection=yes" ];
> +
> +  enableParallelBuilding = true;
> +
> +  meta = {

`license = stdenv.lib.licenses.lgpl21Plus;`
