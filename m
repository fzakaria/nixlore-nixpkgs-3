From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [WIP]: PostgreSQL declarative databases
Date: Mon, 18 Nov 2019 22:34:26 +0000
Message-ID: <72365.rc347645484@nixpkgs.nixlore.dev>
In-Reply-To: <72365.patch.4f8c25a691b3@nixpkgs.nixlore.dev>
References: <72365@nixpkgs.nixlore.dev> <72365.patch.4f8c25a691b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72365#discussion_r347645484
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -97,13 +175,23 @@ in
> [...]
> -          Ensures that the specified databases exist.
> -          This option will never delete existing databases, especially not when the value of this
> -          option is changed. This means that databases created once through this option or
> -          otherwise have to be removed manually.
> +          Ensure the existence of the listed databases with their
> +          respective owner and extensions.
> +
> +          This option will never delete existing databases; if the

needs to be adjusted
