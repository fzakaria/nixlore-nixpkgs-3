From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresqlPackages.postgis: 3.6.4 -> 3.7.0
Date: Tue, 15 Dec 2026 14:12:28 +0000
Message-ID: <601126.rc4930760302@nixpkgs.nixlore.dev>
In-Reply-To: <601126.patch.645db70b9195@nixpkgs.nixlore.dev>
References: <601126@nixpkgs.nixlore.dev> <601126.patch.645db70b9195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601126#discussion_r4930760302
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261215141228.SbewjlYY3ixccpD-0cLk6Ag_-Iipdmc6Hjr9RcL8iPU@z>

> diff --git a/pkgs/servers/sql/postgresql/ext/postgis.nix b/pkgs/servers/sql/postgresql/ext/postgis.nix
> @@ -165,6 +166,66 @@ postgresqlBuildExtension (finalAttrs: {
>      };
>    };
>  
> +  passthru.tests.upgrade =
> +    let
> +      # Start with the actual bundled extensions, including their old library paths.
> +      bundled = finalAttrs.finalPackage.overrideAttrs (

When next postgis version will come out, we may forget to update this test. What about having a `oldVersion` field next to the actual version with a comment, or just a comment near the current version pointing here?

Also, how do you think this test should evolve when next version comes out? We also override the version for address_standardizer and tiger? Or we drop the test entirely?
