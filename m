From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Replacing modules
Date: Wed, 22 Feb 2017 23:39:17 +0000
Message-ID: <22764.rc102603844@nixpkgs.nixlore.dev>
In-Reply-To: <22764.patch.8f503ce015a1@nixpkgs.nixlore.dev>
References: <22764@nixpkgs.nixlore.dev> <22764.patch.8f503ce015a1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22764#discussion_r102603844
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/replace-modules.xml b/nixos/doc/manual/development/replace-modules.xml
> @@ -0,0 +1,48 @@
> [...]
> +let
> +
> +  cfg = config.services.postgresql;
> +
> +in
> +
> +{
> +  disabledModules = [ "services/databases/postgresql.nix" ];

nit: Disabling a module implies that you at least declare the equivalent set of option, otherwise you will probably have error messages because options are defined but never declared.  I suggest you take a smaller existing module than `postgresql`.
