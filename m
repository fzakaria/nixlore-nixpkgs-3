From: "joshainglis" <joshainglis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] postgresqlPackages.postgis: 3.6.4 -> 3.7.0
Date: Wed, 16 Dec 2026 03:26:34 +0000
Message-ID: <601126.rc4940357951@nixpkgs.nixlore.dev>
In-Reply-To: <601126.rc4930760302@nixpkgs.nixlore.dev>
References: <601126@nixpkgs.nixlore.dev> <601126.rc4930760302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601126#discussion_r4940357951
X-GitHub-Login: joshainglis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/sql/postgresql/ext/postgis.nix b/pkgs/servers/sql/postgresql/ext/postgis.nix
> @@ -165,6 +166,66 @@ postgresqlBuildExtension (finalAttrs: {
>      };
>    };
>  
> +  passthru.tests.upgrade =
> +    let
> +      # Start with the actual bundled extensions, including their old library paths.
> +      bundled = finalAttrs.finalPackage.overrideAttrs (

Thanks! I've added comments explaining both points.

The custom `NIXRD` entry verifies that user-defined data survives the upgrade, independently of changes to the upstream dictionary.

I'd keep 3.6.4 pinned as the migration baseline because it represents the bundled extensions before the split. Future updates will automatically test against the current standalone packages. We can revisit the test when we drop support for upgrades from 3.6.

Assisted-by: OpenAI Codex (GPT-6)
