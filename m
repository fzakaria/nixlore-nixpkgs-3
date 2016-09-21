From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pg_repack: init at 1.3.4
Date: Wed, 21 Sep 2016 18:03:53 +0000
Message-ID: <18820.rc79895754@nixpkgs.nixlore.dev>
In-Reply-To: <18820.patch.6d05af5f4c80@nixpkgs.nixlore.dev>
References: <18820@nixpkgs.nixlore.dev> <18820.patch.6d05af5f4c80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18820#discussion_r79895754
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/pg_repack/default.nix b/pkgs/servers/sql/postgresql/pg_repack/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +    name = "pg_repack-${version}";
> +    version = "1.3.4";
> +
> +    buildInputs = [ postgresql openssl zlib readline ];
> +
> +    src = fetchurl {

Please use `fetchFromGitHub` if possible
