From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] ocrmypdf: init
Date: Fri, 02 Aug 2019 08:07:19 +0000
Message-ID: <65775.rc310024087@nixpkgs.nixlore.dev>
In-Reply-To: <65775.r270037595@nixpkgs.nixlore.dev>
References: <65775@nixpkgs.nixlore.dev> <65775.r270037595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65775#discussion_r310024087
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/ocrmypdf/default.nix b/pkgs/development/python-modules/ocrmypdf/default.nix
> @@ -0,0 +1,118 @@
> [...]
> +    pytest_xdist
> +    pytestcov
> +    pytestrunner
> +    python-xmp-toolkit
> +    setuptools
> +  ] ++ runtimeDeps;
> +
> +  runtimeDeps = [

This is not a valid attribute and should be moved to a `let ... in` expression.
