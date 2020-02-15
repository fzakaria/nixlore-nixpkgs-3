From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: fix guile bindings
Date: Sat, 15 Feb 2020 22:10:17 +0000
Message-ID: <80206.rc379859358@nixpkgs.nixlore.dev>
In-Reply-To: <80206.rc379858683@nixpkgs.nixlore.dev>
References: <80206@nixpkgs.nixlore.dev> <80206.rc379858683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80206#discussion_r379859358
X-GitHub-Login: Thra11
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gnutls/default.nix b/pkgs/development/libraries/gnutls/default.nix
> @@ -57,8 +57,12 @@ stdenv.mkDerivation {
> [...]
>      "--enable-fast-install"
>      "--with-unbound-root-key-file=${dns-root-data}/root.key"
> -  ] ++ lib.optional guileBindings
> -    [ "--enable-guile" "--with-guile-site-dir=\${out}/share/guile/site" ];
> +  ] ++ lib.optional guileBindings [
> +    "--enable-guile"
> +    "--with-guile-site-dir=\${out}/share/guile/site"
> +    "--with-guile-site-ccache-dir=\${out}/share/guile/site"

Does the fact your suggested `site-ccache` is a subdirectory of the `site` directory (which *is* added to the guile load paths), mean that it will work?
