From: "Thra11" <Thra11@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: fix guile bindings
Date: Sat, 15 Feb 2020 22:07:12 +0000
Message-ID: <80206.rc379859207@nixpkgs.nixlore.dev>
In-Reply-To: <80206.rc379858683@nixpkgs.nixlore.dev>
References: <80206@nixpkgs.nixlore.dev> <80206.rc379858683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80206#discussion_r379859207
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

I originally had it as `${out}/lib/guile/2.2/site-ccache`, based on the guile default on other systems being `/usr/lib/guile/2.2/site-ccache`. However, I changed it to `${out}/share/guile/site` because
1. That's what the only other package (`guile-xcb`) using this configure flag does.
2. There's no mention of a directory named `site-ccache` in `pkgs/development/interpreters/guile/setup-hook-2.2.sh`
