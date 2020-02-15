From: "JohnAZoidberg" <JohnAZoidberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnutls: fix guile bindings
Date: Sat, 15 Feb 2020 22:25:54 +0000
Message-ID: <80206.rc379860116@nixpkgs.nixlore.dev>
In-Reply-To: <80206.rc379858683@nixpkgs.nixlore.dev>
References: <80206@nixpkgs.nixlore.dev> <80206.rc379858683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80206#discussion_r379860116
X-GitHub-Login: JohnAZoidberg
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

Hmm. Since we seem to put it in `/share/guile` everywhere, let's do that and not `lib/guile`.

If it works without the `site-ccache` suffix, that's fine.
It's just a little bit more neat, if it's got its own subdirectory.
That's what they do upstream, too: https://gitlab.com/gnutls/gnutls/commit/499a021b968033057944492ee3074f0898aa4dba#d5b4de16d947214ec306bd57bed1bd23a939b5f9_23_27
And in Guix's "nixpkgs": http://git.savannah.gnu.org/cgit/guix.git/tree/gnu/packages/tls.scm#n200
