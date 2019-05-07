From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.macropy: init at 1.10b2
Date: Tue, 07 May 2019 20:49:50 +0000
Message-ID: <61094.rc281823982@nixpkgs.nixlore.dev>
In-Reply-To: <61094.rc281801578@nixpkgs.nixlore.dev>
References: <61094@nixpkgs.nixlore.dev> <61094.rc281801578@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61094#discussion_r281823982
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/macropy/default.nix b/pkgs/development/python-modules/macropy/default.nix
> @@ -0,0 +1,30 @@
> +{ lib
> +, buildPythonPackage
> +, fetchFromGitHub
> +, python
> +, isPy27
> +}:

Usually like

```nix
...

pinqSupport ? false, sqlalchemy
}:

propagatedBuildInputs = [
]
++ lib.optional pingSupport sqlalchemy
;
```

##### btw, I don't think the modules for the `extras` are all packaged so you can just add a comment for the others
