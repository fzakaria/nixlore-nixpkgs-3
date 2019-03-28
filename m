From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ldap: set proper User= and Group= for nslcd service
Date: Thu, 28 Mar 2019 11:14:16 +0000
Message-ID: <58419.rc269953699@nixpkgs.nixlore.dev>
In-Reply-To: <58419.patch.8817bbefdbe9@nixpkgs.nixlore.dev>
References: <58419@nixpkgs.nixlore.dev> <58419.patch.8817bbefdbe9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58419#discussion_r269953699
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/ldap.nix b/nixos/modules/config/ldap.nix
> @@ -27,26 +27,35 @@ let
> [...]
> +      "rootpwmoddn ${cfg.daemon.rootpwmoddn}" }
> +    ${optionalString (cfg.daemon.extraConfig != "") cfg.daemon.extraConfig }
> +  '';
> +
> +  # nslcd normally reads configuration from /etc/nslcd.conf.
> +  # this file might contain secrets. We append those at runtime,
> +  # so redirect it's location to something more temporary.
> +  nslcdWrapped = stdenv.mkDerivation {

nit: could use `stdenvNoCC.mkDerivation` or `runCommandNoCC`?
