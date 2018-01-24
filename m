From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Pyrseas: init at 0.8.0
Date: Wed, 24 Jan 2018 15:24:04 +0000
Message-ID: <34225.rc163578919@nixpkgs.nixlore.dev>
In-Reply-To: <34225.patch.9da9c6b6fcce@nixpkgs.nixlore.dev>
References: <34225@nixpkgs.nixlore.dev> <34225.patch.9da9c6b6fcce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34225#discussion_r163578919
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/database/pyrseas/default.nix b/pkgs/development/tools/database/pyrseas/default.nix
> @@ -0,0 +1,43 @@
> [...]
> +    propagatedBuildInputs = [
> +      python27Packages.psycopg2
> +      python27Packages.pytest
> +    ];
> +  };
> +in
> +
> +python27Packages.buildPythonPackage rec {

This is an application, so `buildPythonApplication`
