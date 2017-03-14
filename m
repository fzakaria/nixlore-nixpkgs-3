From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vulnix: init at 1.2.2
Date: Tue, 14 Mar 2017 18:23:04 +0000
Message-ID: <23863.rc105989525@nixpkgs.nixlore.dev>
In-Reply-To: <23863.rc105842758@nixpkgs.nixlore.dev>
References: <23863@nixpkgs.nixlore.dev> <23863.rc105842758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23863#discussion_r105989525
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/vulnix/requirements.nix b/pkgs/tools/security/vulnix/requirements.nix
> @@ -0,0 +1,531 @@
> [...]
> +      license = licenses.mit;
> +      description = "the modular source code checker: pep8, pyflakes and co";
> +    };
> +  };
> +
> +
> +
> +  lxml = buildPythonPackage {

At the same time, managing versions in python-packages.nix is tedious, but it seems like we should address that more broadly than an individual package. If you absolutely must use a specific version, perhaps do something like `pythonPackages.overrideDerivation (_: src = fetchPypi ...)`? That way you can at least share any nix-specific patches people have applied to the other version, and we share more code.
