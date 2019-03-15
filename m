From: "florianjacob" <florianjacob@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/postgresql: add ensureDatabases & ensureUsers options
Date: Fri, 15 Mar 2019 16:04:52 +0000
Message-ID: <56720.rc266047055@nixpkgs.nixlore.dev>
In-Reply-To: <56720.patch.44a798e36f06@nixpkgs.nixlore.dev>
References: <56720@nixpkgs.nixlore.dev> <56720.patch.44a798e36f06@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56720#discussion_r266047055
X-GitHub-Login: florianjacob
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/databases/postgresql.nix b/nixos/modules/services/databases/postgresql.nix
> @@ -105,6 +105,52 @@ in
> [...]
> +          Ensures that the specified databases exist.
> +          This option will never delete existing databases, especially not when the value of this
> +          option is changed. This means that databases created once through this option or
> +          otherwise have to be removed manually.
> +        '';
> +        example = [
> +          "nextcloud"
> +          "matomo"

Matomo does not support PostreSQL, something else should be listed as an example here.
