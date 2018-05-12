From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] truffleHog: init at 2.0.91
Date: Sat, 12 May 2018 07:35:31 +0000
Message-ID: <40391.rc187766989@nixpkgs.nixlore.dev>
In-Reply-To: <40391.patch.5efce7c43d26@nixpkgs.nixlore.dev>
References: <40391@nixpkgs.nixlore.dev> <40391.patch.5efce7c43d26@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40391#discussion_r187766989
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2843,20 +2843,39 @@ in {
>        homepage = https://github.com/gitpython-developers/gitdb;
>        license = licenses.bsd3;
>      };
> +  };
> +
> +  gitdb2 = buildPythonPackage rec {

We are moving Python expressions out of `pkgs/top-level/python-packages.nix` into `pkgs/development/python-modules/<module>/default.nix`.

Please move the expression there, and call it from `pkgs/top-level/python-packages.nix` using `callPackage ../development/python-modules/<package> { };`.
