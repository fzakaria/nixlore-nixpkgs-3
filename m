From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.releases: init at 1.6.1
Date: Sun, 16 Jun 2019 21:20:42 +0000
Message-ID: <63237.rc294100812@nixpkgs.nixlore.dev>
In-Reply-To: <63237.rc294099017@nixpkgs.nixlore.dev>
References: <63237@nixpkgs.nixlore.dev> <63237.rc294099017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63237#discussion_r294100812
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/releases/default.nix b/pkgs/development/python-modules/releases/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +
> +  # Use compatible sphinx versions
> +  prePatch = ''
> +    substituteInPlace setup.py \
> +      --replace "sphinx>=1.3,<1.8" "sphinx ~= 1.3"
> +  '';
> +
> +  # Tests excluded from sdist packagen

Looks like he runs all his tests through another package of his called `invocations`, problem is that they are circular dependencies of each other, and the dependency management  on invocations is.... [loose](https://github.com/pyinvoke/invocations/blob/bbf1b319bd1536817d5301ceb9eeb2f31830e5dc/setup.py#L11). I'll just open a PR on his repo to fix the setup.py and it should be easier to package and test.
