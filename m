From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Set of redwax modules (modular/federated PKI Tooling)
Date: Sat, 14 Dec 2019 18:08:08 +0000
Message-ID: <75620.rc357930603@nixpkgs.nixlore.dev>
In-Reply-To: <75620.rc357893340@nixpkgs.nixlore.dev>
References: <75620@nixpkgs.nixlore.dev> <75620.rc357893340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75620#discussion_r357930603
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/http/apache-modules/mod_ca/default.nix b/pkgs/servers/http/apache-modules/mod_ca/default.nix
> @@ -0,0 +1,33 @@
> [...]
> + buildInputs = [ gnused coreutils pkgconfig apacheHttpd openssl openldap ];
> +
> + configurePlatforms = [];
> + configureFlags = [
> +       "--with-apxs=${apacheHttpd.dev}/bin/apxs"
> +	];
> +
> + installPhase = "make INCLUDEDIR=$out/include LIBEXECDIR=$out/libexec install";

I think there is a value in mirroring the FHS structure inside `$out` so that people coming from other distros can quickly understand the output tree. We have been already doing such transitions (https://github.com/NixOS/nixpkgs/pull/43992, https://github.com/NixOS/nixpkgs/pull/30428). Of course it is harder when no such standard location exists. On Arch [`apache`](https://www.archlinux.org/packages/extra/x86_64/apache/) uses `lib/httpd/modules`, while [`lighttpd`](https://www.archlinux.org/packages/extra/x86_64/lighttpd/) uses `lib/lighttpd`. It definitely should not be in `$out/modules`, though.

Indeed, `gnome-user-share` runs its own `httpd` instance but I would not say it is that different from NixOS module – it is just another instance of extensibility conflicting with immutable store, a well understood issue. The only difference is that in the module, we are creating a configuration from scratch so we can just put in whatever module paths we want, whereas in `gnome-user-share`, we are re-using the upstream config so we need to patch the paths there to combat the assumption that all modules are in a single directory.
