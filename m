From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] google-music-scripts: fix build
Date: Wed, 03 Jul 2019 03:24:00 +0000
Message-ID: <64221.rc299763117@nixpkgs.nixlore.dev>
In-Reply-To: <64221.patch.a96bab416a39@nixpkgs.nixlore.dev>
References: <64221@nixpkgs.nixlore.dev> <64221.patch.a96bab416a39@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64221#discussion_r299763117
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/loguru/default.nix b/pkgs/development/python-modules/loguru/default.nix
> @@ -0,0 +1,23 @@
> +{ lib, buildPythonPackage, fetchPypi, isPy2, pytest, colorama }:
> +
> +buildPythonPackage rec {
> +  pname = "loguru";
> +  version = "0.3.0";
> +  disabled = isPy2;

```suggestion
  
  disabled = isPy27;
```

fix eval, whitespace
