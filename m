From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Set of redwax modules (modular/federated PKI Tooling)
Date: Sat, 14 Dec 2019 12:55:31 +0000
Message-ID: <75620.rc357916358@nixpkgs.nixlore.dev>
In-Reply-To: <75620.rc357893340@nixpkgs.nixlore.dev>
References: <75620@nixpkgs.nixlore.dev> <75620.rc357893340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75620#discussion_r357916358
X-GitHub-Login: aanderse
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

If I take a look at some standard config shipped with `Debian they use `modules/`:
```
cat /etc/apache2/mods-enabled/php7.3.load
# Conflicts: php5
# Depends: mpm_prefork
LoadModule php7_module /usr/lib/apache2/modules/libphp7.3.so
```

I'm pretty sure I've seen `libexecdir/` or some such too... maybe on `RHEL`?

Also `apacheHttpd` via `services.httpd` on NixOS won't automatically find any of your apache modules which aren't part of the `apacheHttpd` package itself. You need to explicitly tell the `httpd` service about them via the `services.httpd.extraModules` option like so:
```
services.httpd.extraModules = [
  { name = "mod_ca"; path = "${pkgs.apacheHttpdPackages}/modules/mod_ca.so"; }
];
```

Notice that I have to specify the whole path. So you can use either `libexecdir` or `modules`, but most packages use `modules` in nixpkgs. No hard requirement.

What would your PR against apache look like? Are you talking about the package or the service?

PS. Actually typing this out makes me realize how tedious the whole `.extraModules path` thing is... PR incoming are some point to make that easier and less error prone.
