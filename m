From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/24] resholve: init at 0.4.0
Date: Thu, 31 Dec 2020 00:28:20 +0000
Message-ID: <85827.rc550364088@nixpkgs.nixlore.dev>
In-Reply-To: <85827.patch.714c0b924df0@nixpkgs.nixlore.dev>
References: <85827@nixpkgs.nixlore.dev> <85827.patch.714c0b924df0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85827#discussion_r550364088
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/misc/resholve/deps.nix b/pkgs/development/misc/resholve/deps.nix
> @@ -0,0 +1,150 @@
> [...]
> +      fetchSubmodules = true;
> +    };
> +    # just for submodule IIRC
> +    nativeBuildInputs = [ git ];
> +  };
> +
> +  # resholve's primary dependency is this developer build of the oil shell.
> +  oildev = python27.pkgs.buildPythonPackage rec {

You should use declare `buildPythonPackage` as a parameter instead, even if this package is only build using Python 2.7. To make this build fails with Python 3, use something like this: https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/venusian/default.nix#L12 (but with `disabled = !isPy27` instead).
