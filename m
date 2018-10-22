From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add pythonPackage.wrf-python
Date: Mon, 22 Oct 2018 19:37:11 +0000
Message-ID: <48835.rc227109239@nixpkgs.nixlore.dev>
In-Reply-To: <48835.patch.6dda7841bb94@nixpkgs.nixlore.dev>
References: <48835@nixpkgs.nixlore.dev> <48835.patch.6dda7841bb94@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48835#discussion_r227109239
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wrf-python/default.nix b/pkgs/development/python-modules/wrf-python/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +
> +  doCheck = false;
> +
> +  meta = {
> +    description = "WRF postprocessing library for Python";
> +    homepage = http://wrf-python.rtfd.org;
> +    license = lib.licenses.asl20;
> +    platforms = lib.platforms.all;

No need for `platforms = platforms.all` this is controlled by `buildPythonPackage`
