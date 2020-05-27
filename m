From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] agda-pkg: init at 0.1.50
Date: Wed, 27 May 2020 05:40:45 +0000
Message-ID: <88015.rc430868450@nixpkgs.nixlore.dev>
In-Reply-To: <88015.patch.db1bed388503@nixpkgs.nixlore.dev>
References: <88015@nixpkgs.nixlore.dev> <88015.patch.db1bed388503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88015#discussion_r430868450
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/agda-pkg/default.nix b/pkgs/development/tools/agda-pkg/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +  disabled = !(pythonAtLeast "3.6");
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "07smmys9994gncsvd069iicyvj2k3yllwh77p6xr784bk11dnn8q";
> +  };
> +
> +  doCheck = false;

at least ensure it executes.
```suggestion
  checkPhase = ''
    $out/bin/agda --help > /dev/null
```
