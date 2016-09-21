From: "groxxda" <groxxda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pg_repack: init at 1.3.4
Date: Wed, 21 Sep 2016 18:03:24 +0000
Message-ID: <18820.rc79895656@nixpkgs.nixlore.dev>
In-Reply-To: <18820.patch.6d05af5f4c80@nixpkgs.nixlore.dev>
References: <18820@nixpkgs.nixlore.dev> <18820.patch.6d05af5f4c80@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18820#discussion_r79895656
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/pg_repack/default.nix b/pkgs/servers/sql/postgresql/pg_repack/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +        the physical order of clustered indexes. Unlike CLUSTER and VACUUM FULL it works online, without holding an
> +        exclusive lock on the processed tables during processing. pg_repack is efficient to boot,
> +        with performance comparable to using CLUSTER directly.
> +      '';
> +      license = licenses.bsd2;
> +      maintainers = with maintainers; [ danbst ];
> +      homepage = https://github.com/reorg/pg_repack;
> +      inherit (postgresql.meta) plarforms;

typo: platforms
