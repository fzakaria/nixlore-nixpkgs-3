From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Set of redwax modules (modular/federated PKI Tooling)
Date: Sat, 14 Dec 2019 17:12:23 +0000
Message-ID: <75620.rc357928320@nixpkgs.nixlore.dev>
In-Reply-To: <75620.rc357893340@nixpkgs.nixlore.dev>
References: <75620@nixpkgs.nixlore.dev> <75620.rc357893340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75620#discussion_r357928320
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

I have never used `gnome-user-share` but after quickly looking through the derivation and upstream documentation I'm left with the impression that `gnome-user-share` possibly spawns an `apacheHttpd` executable and provides configuration to instruct `apacheHttpd` where apache modules are. This is very separate from how the `services.httpd` nixos module works.

Maybe @jtojnar or @worldofpeace might have some more insight into this, as the resident `gnome` experts, and all around very bright :bulb: people.
